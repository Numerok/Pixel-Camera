package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.hardware.camera2.CaptureRequest;
import android.os.Handler;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;

/**
 * Independent AE / AF / WB lock controls for Pixel Camera 11.3 (v1.2.6).
 *
 * - Slot-driven placement via native Quick Access Controls customization:
 *   reuses unused Locx.g (HDR_STRENGTH, ID=6) as a transparent placeholder
 *   card ("AE / AF / WB Lock") inside Lpux / Lqul / Lqxj, and renders 3
 *   compact rounded pills (AE, AF, WB) strictly inside that reserved slot.
 *   Hidden automatically when unassigned, paused, or any slider is expanded.
 * - Immediate 3A dispatch via live Lvec capture session (Lvgg.r(new Lvex(...)))
 *   plus tk.smali CaptureRequest.Builder guard for rebuild consistency.
 * - Preserves native viewfinder tap+hold yellow lock circle and syncs state
 *   with FocusIndicatorView.y(boolean) (tapping AE/AF syncs the native lock
 *   state; tapping WB dispatches CONTROL_AWB_LOCK independently).
 * - Auto-unlocks AF when camera/lens changes to prevent frozen focus.
 *
 * Zero inner classes. Pure ASCII.
 */
public final class Tomte3aLockHelper
        implements View.OnClickListener, View.OnLayoutChangeListener, Runnable {
    private static final String LOG_TAG = "Tomte3A";
    private static final String PATCH_KEY = "manual_3a_locks";

    public static final int PLACEHOLDER_LOCX_ID = 6; // Locx.g (HDR_STRENGTH)
    public static final int STOCK_LOCK_ICON_RES = 0x7f080394; // drawable/ic_afae_lock_24px
    private static final int STOCK_FALLBACK_TITLE_RES = 0x7f1304b1; // Exposure
    private static final String TITLE_RES_NAME = "tomte_qa_3a_lock_title";

    private static final String SLOT_LEFT_1 = "pref_quick_access_slot_left_1_id";
    private static final String SLOT_LEFT_2 = "pref_quick_access_slot_left_2_id";
    private static final String SLOT_RIGHT_1 = "pref_quick_access_slot_right_1_id";
    private static final String SLOT_RIGHT_2 = "pref_quick_access_slot_right_2_id";

    private static final String OVERLAY_TAG = "tomte_3a_lock_rail";
    private static final String QAC_CLASS_SUFFIX = ".QuickAccessControls";

    private static final int ID_AE = 0x7F0A0791;
    private static final int ID_AF = 0x7F0A0792;
    private static final int ID_WB = 0x7F0A0793;

    private static final int COLOR_CARD_BG = 0x8C1E1E1E;

    private static final int COLOR_UNLOCKED_BG = 0x2EFFFFFF;
    private static final int COLOR_UNLOCKED_STROKE = 0x24FFFFFF;
    private static final int COLOR_UNLOCKED_TEXT = 0xD9FFFFFF;

    private static final int COLOR_LOCKED_BG = 0xFFFBBF24;
    private static final int COLOR_LOCKED_STROKE = 0xFFFCD34D;
    private static final int COLOR_LOCKED_TEXT = 0xFF111827;

    private static final float FOCAL_CHANGE_EPSILON = 0.25f;

    private static final Tomte3aLockHelper INSTANCE = new Tomte3aLockHelper();
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());

    private static volatile boolean sAeLocked;
    private static volatile boolean sAfLocked;
    private static volatile boolean sWbLocked;

    private static volatile boolean sPendingAeUnlock;
    private static volatile boolean sPendingAfUnlock;
    private static volatile boolean sPendingWbUnlock;

    private static volatile boolean sSliderExpanded;
    private static volatile boolean sSyncingNativeIndicator;

    private static volatile float sLastFocusDistance = -1.0f;
    private static volatile float sLockedFocusDistance = -1.0f;
    private static volatile float sLastFocalLength = -1.0f;
    private static volatile String sLastCameraId;

    private static volatile int sCachedTitleResId;
    private static volatile int sCachedQacTop = -1;
    private static volatile int sCachedQacHeight = -1;
    private static volatile int sLastLoggedSlot = -2;
    private static volatile String sLastLoggedGeom;

    private static volatile boolean sHasReportedSlots;
    private static volatile boolean sReportedIsRight;
    private static volatile int sReportedRow = -1;

    private static volatile WeakReference<Object> sLiveSessionRef;
    private static volatile Method sLiveSessionSetMethod;
    private static volatile Method sLock3AMethod;
    private static volatile Method sUnlock3AMethod;
    private static volatile Constructor<?> sParamCtor;

    private static volatile WeakReference<Object> sFocusIndicatorRef;
    private static volatile Method sFocusSetLockedMethod;

    private static volatile WeakReference<Activity> sActivityRef;
    private static volatile WeakReference<LinearLayout> sContainerRef;
    private static volatile WeakReference<TextView> sAePillRef;
    private static volatile WeakReference<TextView> sAfPillRef;
    private static volatile WeakReference<TextView> sWbPillRef;
    private static volatile WeakReference<View> sQacViewRef;

    private Tomte3aLockHelper() {
    }

    // ---- Feature & resource helpers ----

    public static boolean isPatchEnabled() {
        try {
            return TomteInitHelper.isPatchEnabled(PATCH_KEY);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static int getLockIconResId() {
        return STOCK_LOCK_ICON_RES;
    }

    public static int resolveTitleResId() {
        int cached = sCachedTitleResId;
        if (cached != 0) {
            return cached;
        }
        try {
            Context ctx = TomteInitHelper.getApplicationContext();
            if (ctx == null) {
                WeakReference<Activity> actRef = sActivityRef;
                ctx = actRef != null ? actRef.get() : null;
            }
            if (ctx != null) {
                Resources res = ctx.getResources();
                int id = res.getIdentifier(TITLE_RES_NAME, "string", ctx.getPackageName());
                if (id != 0) {
                    sCachedTitleResId = id;
                    return id;
                }
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "resolveTitleResId failed", t);
        }
        return STOCK_FALLBACK_TITLE_RES;
    }

    public static int parsePrefInt(Object raw) {
        if (raw instanceof Number) {
            return ((Number) raw).intValue();
        }
        if (raw instanceof CharSequence) {
            String s = raw.toString().trim();
            if (s.length() > 0) {
                try {
                    return Integer.parseInt(s);
                } catch (NumberFormatException ignored) {
                }
            }
        }
        return -1;
    }

    private static int readIntPref(SharedPreferences sp, String key) {
        try {
            return parsePrefInt(sp.getAll().get(key));
        } catch (Throwable t) {
            Log.w(LOG_TAG, "readIntPref failed for " + key, t);
            return -1;
        }
    }

    public static void onQuickAccessSlotsResolved(boolean isRight, int rowIdx) {
        boolean changed = !sHasReportedSlots
                || sReportedIsRight != isRight
                || sReportedRow != rowIdx;
        sHasReportedSlots = true;
        sReportedIsRight = isRight;
        sReportedRow = rowIdx;
        if (changed) {
            Log.i(LOG_TAG, "onQuickAccessSlotsResolved isRight=" + isRight + " row=" + rowIdx);
            scheduleUiRefresh();
        } else if (rowIdx >= 0 && needsUiAttach()) {
            scheduleUiRefresh();
        }
    }

    public static int findAssignedSlot(Context ctx) {
        if (sHasReportedSlots) {
            if (sReportedRow < 0) {
                return -1;
            }
            int row = sReportedRow == 0 ? 0 : 1;
            return sReportedIsRight ? (2 + row) : row;
        }
        if (ctx == null) {
            return -1;
        }
        try {
            SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(ctx);
            if (readIntPref(sp, SLOT_LEFT_1) == PLACEHOLDER_LOCX_ID) {
                return 0;
            }
            if (readIntPref(sp, SLOT_LEFT_2) == PLACEHOLDER_LOCX_ID) {
                return 1;
            }
            if (readIntPref(sp, SLOT_RIGHT_1) == PLACEHOLDER_LOCX_ID) {
                return 2;
            }
            if (readIntPref(sp, SLOT_RIGHT_2) == PLACEHOLDER_LOCX_ID) {
                return 3;
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "findAssignedSlot failed", t);
        }
        return -1;
    }

    public static boolean isAeLocked() {
        return sAeLocked;
    }

    public static boolean isAfLocked() {
        return sAfLocked;
    }

    public static boolean isWbLocked() {
        return sWbLocked;
    }

    public static boolean isSliderExpanded() {
        return sSliderExpanded;
    }

    // ---- Live Lvec capture session registration & immediate dispatch ----

    public static void registerLiveSession(Object session) {
        if (session == null) {
            return;
        }
        try {
            sLiveSessionRef = new WeakReference<Object>(session);
            Class<?> cls = session.getClass();
            if (sLock3AMethod == null) {
                sLock3AMethod = cls.getMethod("w", boolean.class, boolean.class, boolean.class);
            }
            if (sUnlock3AMethod == null) {
                sUnlock3AMethod = cls.getMethod("x", boolean.class, boolean.class, boolean.class);
            }
            if (sLiveSessionSetMethod == null || sParamCtor == null) {
                Class<?> vexClass = Class.forName("vex");
                Constructor<?> ctor = vexClass.getConstructor(CaptureRequest.Key.class, Object.class);
                Method rMethod = cls.getMethod("r", vexClass);
                sParamCtor = ctor;
                sLiveSessionSetMethod = rMethod;
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "registerLiveSession failed", t);
        }
    }

    private static void dispatch3A(boolean lock, boolean af, boolean ae, boolean awb) {
        WeakReference<Object> ref = sLiveSessionRef;
        Object session = ref != null ? ref.get() : null;
        Method m = lock ? sLock3AMethod : sUnlock3AMethod;
        String name = lock ? "w" : "x";
        if (session == null || m == null) {
            Log.i(LOG_TAG, "dispatch3A skipped (no live Lvec session): " + name
                    + "(af=" + af + ",ae=" + ae + ",awb=" + awb + ")");
            return;
        }
        try {
            m.invoke(session, Boolean.valueOf(af), Boolean.valueOf(ae), Boolean.valueOf(awb));
            Log.i(LOG_TAG, "Lvec." + name + "(af=" + af + ",ae=" + ae + ",awb=" + awb + ")");
        } catch (Throwable t) {
            Log.w(LOG_TAG, "dispatch3A failed for " + name, t);
        }
    }

    private static void dispatchLiveKey(CaptureRequest.Key<?> key, Object value) {
        if (key == null || value == null) {
            return;
        }
        WeakReference<Object> ref = sLiveSessionRef;
        Object session = ref != null ? ref.get() : null;
        Method rMethod = sLiveSessionSetMethod;
        Constructor<?> ctor = sParamCtor;
        if (session == null || rMethod == null || ctor == null) {
            Log.i(LOG_TAG, "dispatchLiveKey skipped (no live Lvec session): " + key);
            return;
        }
        try {
            Object param = ctor.newInstance(key, value);
            rMethod.invoke(session, param);
            Log.i(LOG_TAG, "Lvec.r(" + key.getName() + "=" + value + ")");
        } catch (Throwable t) {
            Log.w(LOG_TAG, "dispatchLiveKey failed for " + key, t);
        }
    }

    private static int getCafMode() {
        try {
            return TomteInitHelper.isVideoMode() ? 3 : 4;
        } catch (Throwable ignored) {
            return 4;
        }
    }

    private static void pushAeState(boolean locked) {
        // CONTROL_AE_LOCK is blacklisted in Lvfk.c (Ltpq); use native Lvgg.w/x(af, ae, awb).
        dispatch3A(locked, false, true, false);
    }

    private static void pushWbState(boolean locked) {
        // CONTROL_AWB_LOCK is blacklisted in Lvfk.c (Ltpq); use native Lvgg.w/x(af, ae, awb).
        dispatch3A(locked, false, false, true);
    }

    private static void pushAfState(boolean locked, float focusDist) {
        if (locked) {
            if (focusDist >= 0.0f) {
                dispatchLiveKey(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(0));
                dispatchLiveKey(CaptureRequest.LENS_FOCUS_DISTANCE, Float.valueOf(focusDist));
            }
        } else {
            dispatchLiveKey(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(getCafMode()));
        }
    }

    // ---- Native FocusIndicatorView registration & bidirectional sync ----

    public static void registerFocusIndicator(Object view) {
        if (view == null) {
            return;
        }
        try {
            sFocusIndicatorRef = new WeakReference<Object>(view);
            if (sFocusSetLockedMethod == null) {
                sFocusSetLockedMethod = view.getClass().getMethod("y", boolean.class);
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "registerFocusIndicator failed", t);
        }
    }

    private static void syncNativeIndicator(boolean locked) {
        WeakReference<Object> ref = sFocusIndicatorRef;
        Object view = ref != null ? ref.get() : null;
        Method method = sFocusSetLockedMethod;
        if (view == null || method == null) {
            return;
        }
        sSyncingNativeIndicator = true;
        try {
            method.invoke(view, Boolean.valueOf(locked));
        } catch (Throwable t) {
            Log.w(LOG_TAG, "syncNativeIndicator failed", t);
        } finally {
            sSyncingNativeIndicator = false;
        }
    }

    public static void onNativeTapHoldLock() {
        onNativeFocusLockChanged(true);
    }

    public static void onNativeFocusLockChanged(boolean locked) {
        if (sSyncingNativeIndicator) {
            return;
        }
        try {
            if (!isPatchEnabled()) {
                return;
            }
            if (locked) {
                sAeLocked = true;
                sPendingAeUnlock = false;
                float d = sLastFocusDistance;
                if (d >= 0.0f) {
                    sLockedFocusDistance = d;
                    sAfLocked = true;
                    sPendingAfUnlock = false;
                }
                sWbLocked = true;
                sPendingWbUnlock = false;
                Log.i(LOG_TAG, "Native tap+hold lock -> locking WB too");
                pushWbState(true);
            } else {
                sAeLocked = false;
                sAfLocked = false;
                sLockedFocusDistance = -1.0f;
                sPendingAeUnlock = false;
                sPendingAfUnlock = false;
                Log.i(LOG_TAG, "Native focus unlock -> cleared AE/AF pills");
            }
            scheduleUiRefresh();
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onNativeFocusLockChanged failed", t);
        }
    }

    // ---- QuickAccessControls slider-expanded callback (Lqva.a) ----

    public static void onQuickAccessSliderExpanded(boolean expanded) {
        boolean changed = (sSliderExpanded != expanded);
        sSliderExpanded = expanded;
        if (changed || (!expanded && needsUiAttach())) {
            scheduleUiRefresh();
        }
    }

    public static void onQuickAccessUpdated() {
        scheduleUiRefresh();
    }

    private static boolean needsUiAttach() {
        WeakReference<View> qacRef = sQacViewRef;
        View qac = qacRef != null ? qacRef.get() : null;
        if (qac == null || !qac.isAttachedToWindow()) {
            return true;
        }
        WeakReference<LinearLayout> cRef = sContainerRef;
        LinearLayout container = cRef != null ? cRef.get() : null;
        return container == null || container.getVisibility() != View.VISIBLE;
    }

    // ---- Manual Focus slider compatibility (smali/qgv.smali) ----

    public static void onManualFocusChanged(float distance) {
        if (distance >= 0.0f && !Float.isNaN(distance) && !Float.isInfinite(distance)) {
            sLastFocusDistance = distance;
            if (sAfLocked) {
                sLockedFocusDistance = distance;
                Log.i(LOG_TAG, "Manual focus updated while AF locked: dist=" + distance);
            }
        }
    }

    // ---- Camera2 Frame Result hook (smali/qsz.smali) ----

    public static void onFrameResult(String cameraId, float focusDistance, float focalLength) {
        try {
            if (focusDistance >= 0.0f && !Float.isNaN(focusDistance) && !Float.isInfinite(focusDistance)) {
                sLastFocusDistance = focusDistance;
            }

            boolean lensSwitched = false;
            if (cameraId != null) {
                String prevId = sLastCameraId;
                if (prevId != null && !prevId.equals(cameraId)) {
                    lensSwitched = true;
                }
                sLastCameraId = cameraId;
            }
            if (focalLength > 0.0f && !Float.isNaN(focalLength)) {
                float prevFocal = sLastFocalLength;
                if (prevFocal > 0.0f && Math.abs(focalLength - prevFocal) > FOCAL_CHANGE_EPSILON) {
                    lensSwitched = true;
                }
                sLastFocalLength = focalLength;
            }

            if (lensSwitched && sAfLocked) {
                sAfLocked = false;
                sLockedFocusDistance = -1.0f;
                sPendingAfUnlock = true;
                pushAfState(false, -1.0f);
                syncNativeIndicator(sAeLocked);
                scheduleUiRefresh();
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onFrameResult failed", t);
        }
    }

    // ---- Camera2 CaptureRequest.Builder hook (smali/tk.smali) ----

    public static void applyLocksToBuilder(CaptureRequest.Builder builder) {
        if (builder == null) {
            return;
        }
        try {
            if (!isPatchEnabled()) {
                if (sAeLocked || sAfLocked || sWbLocked
                        || sPendingAeUnlock || sPendingAfUnlock || sPendingWbUnlock) {
                    boolean unlockAe = sAeLocked || sPendingAeUnlock;
                    boolean unlockWb = sWbLocked || sPendingWbUnlock;
                    boolean unlockAf = sAfLocked || sPendingAfUnlock;
                    sAeLocked = false;
                    sAfLocked = false;
                    sWbLocked = false;
                    sLockedFocusDistance = -1.0f;
                    sPendingAeUnlock = false;
                    sPendingAfUnlock = false;
                    sPendingWbUnlock = false;
                    if (unlockAe) {
                        builder.set(CaptureRequest.CONTROL_AE_LOCK, Boolean.FALSE);
                    }
                    if (unlockWb) {
                        builder.set(CaptureRequest.CONTROL_AWB_LOCK, Boolean.FALSE);
                    }
                    if (unlockAf) {
                        builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(getCafMode()));
                    }
                }
                return;
            }

            if (sAeLocked) {
                builder.set(CaptureRequest.CONTROL_AE_LOCK, Boolean.TRUE);
                sPendingAeUnlock = false;
            } else if (sPendingAeUnlock) {
                builder.set(CaptureRequest.CONTROL_AE_LOCK, Boolean.FALSE);
                sPendingAeUnlock = false;
            }

            if (sWbLocked) {
                builder.set(CaptureRequest.CONTROL_AWB_LOCK, Boolean.TRUE);
                sPendingWbUnlock = false;
            } else if (sPendingWbUnlock) {
                builder.set(CaptureRequest.CONTROL_AWB_LOCK, Boolean.FALSE);
                sPendingWbUnlock = false;
            }

            if (sAfLocked) {
                // Respect manual Focus slider writes instead of overwriting them.
                try {
                    Integer reqMode = builder.get(CaptureRequest.CONTROL_AF_MODE);
                    Float reqDist = builder.get(CaptureRequest.LENS_FOCUS_DISTANCE);
                    if (reqMode != null && reqMode.intValue() == 0
                            && reqDist != null && reqDist.floatValue() >= 0.0f
                            && !Float.isNaN(reqDist.floatValue())
                            && !Float.isInfinite(reqDist.floatValue())
                            && Math.abs(reqDist.floatValue() - sLockedFocusDistance) > 0.001f) {
                        sLockedFocusDistance = reqDist.floatValue();
                    }
                } catch (Throwable ignored) {
                }
                float dist = sLockedFocusDistance;
                if (dist >= 0.0f) {
                    builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(0));
                    builder.set(CaptureRequest.LENS_FOCUS_DISTANCE, Float.valueOf(dist));
                }
                sPendingAfUnlock = false;
            } else if (sPendingAfUnlock) {
                builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(getCafMode()));
                sPendingAfUnlock = false;
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "applyLocksToBuilder failed", t);
        }
    }

    // ---- Internal state setters (immediate Lvec dispatch) ----

    private static void toggleAe() {
        boolean lock = !sAeLocked;
        if (lock) {
            sAeLocked = true;
            sPendingAeUnlock = false;
        } else {
            sAeLocked = false;
            sPendingAeUnlock = true;
        }
        pushAeState(lock);
        syncNativeIndicator(sAeLocked || sAfLocked);
        Log.i(LOG_TAG, "Pill toggle AE -> " + lock);
    }

    private static void toggleAf() {
        boolean lock = !sAfLocked;
        if (lock) {
            float d = sLastFocusDistance;
            if (d >= 0.0f) {
                sLockedFocusDistance = d;
                sAfLocked = true;
                sPendingAfUnlock = false;
                pushAfState(true, d);
                syncNativeIndicator(true);
                Log.i(LOG_TAG, "Pill toggle AF -> true (dist=" + d + ")");
            } else {
                Log.i(LOG_TAG, "AF lock requested before first focus distance result");
            }
        } else {
            sAfLocked = false;
            sLockedFocusDistance = -1.0f;
            sPendingAfUnlock = true;
            pushAfState(false, -1.0f);
            syncNativeIndicator(sAeLocked);
            Log.i(LOG_TAG, "Pill toggle AF -> false");
        }
    }

    private static void toggleWb() {
        boolean lock = !sWbLocked;
        if (lock) {
            sWbLocked = true;
            sPendingWbUnlock = false;
        } else {
            sWbLocked = false;
            sPendingWbUnlock = true;
        }
        // WB is independent: do NOT touch FocusIndicatorView / yellow lock circle.
        pushWbState(lock);
        Log.i(LOG_TAG, "Pill toggle WB -> " + lock);
    }

    // ---- Activity lifecycle hooks (CameraActivity.smali) ----

    public static void onActivityResumed(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            sActivityRef = new WeakReference<Activity>(activity);
            Log.i(LOG_TAG, "onActivityResumed slot=" + findAssignedSlot(activity)
                    + " enabled=" + isPatchEnabled());
            scheduleUiRefresh();
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onActivityResumed failed", t);
        }
    }

    public static void onActivityPaused(Activity activity) {
        try {
            WeakReference<LinearLayout> ref = sContainerRef;
            LinearLayout container = ref != null ? ref.get() : null;
            if (container != null) {
                container.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    // ---- UI attachment, styling & reserved-slot positioning ----

    private static void scheduleUiRefresh() {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            INSTANCE.run();
        } else {
            MAIN_HANDLER.removeCallbacks(INSTANCE);
            MAIN_HANDLER.post(INSTANCE);
        }
    }

    @Override
    public void run() {
        try {
            WeakReference<Activity> actRef = sActivityRef;
            Activity activity = actRef != null ? actRef.get() : null;
            if (activity == null || activity.isFinishing() || activity.isDestroyed()) {
                return;
            }
            ViewGroup content = (ViewGroup) activity.findViewById(android.R.id.content);
            if (content == null) {
                return;
            }

            LinearLayout container = findOrCreateContainer(activity, content);
            int slotIdx = findAssignedSlot(activity);
            if (slotIdx != sLastLoggedSlot) {
                sLastLoggedSlot = slotIdx;
                Log.i(LOG_TAG, "Assigned Quick Access slot=" + slotIdx
                        + " sliderExpanded=" + sSliderExpanded
                        + " patchEnabled=" + isPatchEnabled());
            }
            if (!isPatchEnabled() || slotIdx < 0 || sSliderExpanded) {
                if (container.getVisibility() != View.GONE) {
                    container.setVisibility(View.GONE);
                }
                return;
            }

            attachQacLayoutListener(content);
            updateContainerPosition(activity, content, container, slotIdx);
            updatePillStyles(activity);
            if (container.getVisibility() != View.VISIBLE) {
                container.setVisibility(View.VISIBLE);
                container.bringToFront();
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "UI refresh failed", t);
        }
    }

    @Override
    public void onClick(View view) {
        if (view == null) {
            return;
        }
        try {
            int id = view.getId();
            if (id == ID_AE) {
                toggleAe();
            } else if (id == ID_AF) {
                toggleAf();
            } else if (id == ID_WB) {
                toggleWb();
            } else {
                return;
            }
            view.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP);
            scheduleUiRefresh();
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onClick failed", t);
        }
    }

    @Override
    public void onLayoutChange(
            View v, int left, int top, int right, int bottom,
            int oldLeft, int oldTop, int oldRight, int oldBottom) {
        if (left != oldLeft || top != oldTop || right != oldRight || bottom != oldBottom) {
            scheduleUiRefresh();
        }
    }

    private static LinearLayout findOrCreateContainer(Activity activity, ViewGroup content) {
        WeakReference<LinearLayout> ref = sContainerRef;
        LinearLayout existing = ref != null ? ref.get() : null;
        if (existing != null && existing.getParent() == content) {
            return existing;
        }

        View tagged = content.findViewWithTag(OVERLAY_TAG);
        if (tagged instanceof LinearLayout) {
            LinearLayout found = (LinearLayout) tagged;
            sContainerRef = new WeakReference<LinearLayout>(found);
            return found;
        }

        int padPx = dp(activity, 4);
        int gapPx = dp(activity, 4);

        LinearLayout container = new LinearLayout(activity);
        container.setTag(OVERLAY_TAG);
        container.setOrientation(LinearLayout.VERTICAL);
        container.setGravity(Gravity.CENTER_HORIZONTAL);
        container.setPadding(padPx, padPx, padPx, padPx);
        container.setClickable(true);
        container.setFocusable(false);

        TextView ae = createPill(activity, ID_AE, "AE", 0);
        TextView af = createPill(activity, ID_AF, "AF", gapPx);
        TextView wb = createPill(activity, ID_WB, "WB", gapPx);

        container.addView(ae);
        container.addView(af);
        container.addView(wb);

        sAePillRef = new WeakReference<TextView>(ae);
        sAfPillRef = new WeakReference<TextView>(af);
        sWbPillRef = new WeakReference<TextView>(wb);
        sContainerRef = new WeakReference<LinearLayout>(container);

        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                dp(activity, 44),
                ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.START | Gravity.TOP);
        content.addView(container, lp);
        return container;
    }

    private static TextView createPill(Activity activity, int id, String label, int topMarginPx) {
        TextView tv = new TextView(activity);
        tv.setId(id);
        tv.setText(label);
        tv.setGravity(Gravity.CENTER);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setIncludeFontPadding(false);
        tv.setClickable(true);
        tv.setFocusable(true);
        tv.setOnClickListener(INSTANCE);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 30));
        lp.topMargin = topMarginPx;
        tv.setLayoutParams(lp);
        return tv;
    }

    private static void applyContainerBackground(Activity activity, LinearLayout container, boolean isRight) {
        float r = dp(activity, 16);
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setShape(GradientDrawable.RECTANGLE);
        cardBg.setColor(COLOR_CARD_BG);
        if (isRight) {
            cardBg.setCornerRadii(new float[] { r, r, 0f, 0f, 0f, 0f, r, r });
        } else {
            cardBg.setCornerRadii(new float[] { 0f, 0f, r, r, r, r, 0f, 0f });
        }
        container.setBackground(cardBg);
    }

    private static void updatePillStyles(Activity activity) {
        stylePill(activity, sAePillRef, sAeLocked);
        stylePill(activity, sAfPillRef, sAfLocked);
        stylePill(activity, sWbPillRef, sWbLocked);
    }

    private static void stylePill(Activity activity, WeakReference<TextView> ref, boolean locked) {
        TextView tv = ref != null ? ref.get() : null;
        if (tv == null) {
            return;
        }
        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.RECTANGLE);
        bg.setCornerRadius(dp(activity, 10));
        if (locked) {
            bg.setColor(COLOR_LOCKED_BG);
            bg.setStroke(dp(activity, 1), COLOR_LOCKED_STROKE);
            tv.setTextColor(COLOR_LOCKED_TEXT);
            tv.setAlpha(1.0f);
        } else {
            bg.setColor(COLOR_UNLOCKED_BG);
            bg.setStroke(dp(activity, 1), COLOR_UNLOCKED_STROKE);
            tv.setTextColor(COLOR_UNLOCKED_TEXT);
            tv.setAlpha(0.85f);
        }
        tv.setBackground(bg);
    }

    private static void attachQacLayoutListener(ViewGroup content) {
        WeakReference<View> ref = sQacViewRef;
        View existing = ref != null ? ref.get() : null;
        if (existing != null && existing.isAttachedToWindow()) {
            return;
        }
        View qac = findQuickAccessControls(content);
        if (qac != null) {
            qac.removeOnLayoutChangeListener(INSTANCE);
            qac.addOnLayoutChangeListener(INSTANCE);
            sQacViewRef = new WeakReference<View>(qac);
        }
    }

    private static View findQuickAccessControls(View root) {
        if (root == null) {
            return null;
        }
        if (root.getClass().getName().endsWith(QAC_CLASS_SUFFIX)) {
            return root;
        }
        if (root instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) root;
            int n = vg.getChildCount();
            for (int i = 0; i < n; i++) {
                View found = findQuickAccessControls(vg.getChildAt(i));
                if (found != null) {
                    return found;
                }
            }
        }
        return null;
    }

    private static int getVisualRowIndex(Context ctx, int slotIdx) {
        if (sHasReportedSlots && sReportedRow >= 0) {
            return sReportedRow == 0 ? 0 : 1;
        }
        if (slotIdx == 0 || slotIdx == 2) {
            return 0;
        }
        try {
            SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(ctx);
            int firstId = readIntPref(sp, slotIdx == 1 ? SLOT_LEFT_1 : SLOT_RIGHT_1);
            return firstId >= 0 ? 1 : 0;
        } catch (Throwable t) {
            Log.w(LOG_TAG, "getVisualRowIndex failed", t);
            return 0;
        }
    }

    private static void updateContainerPosition(
            Activity activity, ViewGroup content, LinearLayout container, int slotIdx) {
        boolean isRight = (slotIdx == 2 || slotIdx == 3);
        int visualRow = getVisualRowIndex(activity, slotIdx);

        applyContainerBackground(activity, container, isRight);

        int contentH = content.getHeight();
        if (contentH <= 0) {
            contentH = activity.getResources().getDisplayMetrics().heightPixels;
        }

        int qacTopPx = sCachedQacTop;
        int qacH = sCachedQacHeight;
        WeakReference<View> qacRef = sQacViewRef;
        View qac = qacRef != null ? qacRef.get() : null;
        if (qac != null && qac.isAttachedToWindow() && qac.getWidth() > 0 && qac.getHeight() > 0) {
            int[] qacLoc = new int[2];
            int[] contentLoc = new int[2];
            qac.getLocationInWindow(qacLoc);
            content.getLocationInWindow(contentLoc);
            qacTopPx = qacLoc[1] - contentLoc[1];
            qacH = qac.getHeight();
            sCachedQacTop = qacTopPx;
            sCachedQacHeight = qacH;
        }

        // Edge-dock card height: 3 * 30dp + 2 * 4dp gap + 2 * 4dp pad = 106dp.
        int stackH = dp(activity, 106);
        int slotPitch = dp(activity, 114);
        int slotCenterY;
        if (qacTopPx >= 0 && qacH > 0) {
            if (qacH > dp(activity, 140)) {
                slotCenterY = qacTopPx + (qacH / 4) + (visualRow * (qacH / 2));
            } else {
                slotCenterY = qacTopPx + (qacH / 2) + (visualRow * slotPitch);
            }
        } else {
            // Fallback matching native Quick Access vertical bands (~36% / ~54% of root height).
            float frac = visualRow == 0 ? 0.36f : 0.54f;
            slotCenterY = Math.round(contentH * frac);
        }
        int topMargin = slotCenterY - (stackH / 2);
        int minTop = dp(activity, 88);
        int maxTop = Math.max(minTop, contentH - dp(activity, 210));
        if (topMargin < minTop) {
            topMargin = minTop;
        } else if (topMargin > maxTop) {
            topMargin = maxTop;
        }

        int cardW = dp(activity, 44);
        int edgeMargin = 0;
        int gravity = (isRight ? Gravity.END : Gravity.START) | Gravity.TOP;

        ViewGroup.LayoutParams rawLp = container.getLayoutParams();
        FrameLayout.LayoutParams lp;
        boolean created = false;
        if (rawLp instanceof FrameLayout.LayoutParams) {
            lp = (FrameLayout.LayoutParams) rawLp;
        } else {
            lp = new FrameLayout.LayoutParams(
                    cardW,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    gravity);
            created = true;
        }
        if (created
                || lp.width != cardW
                || lp.gravity != gravity
                || lp.topMargin != topMargin
                || lp.getMarginStart() != edgeMargin
                || lp.getMarginEnd() != edgeMargin) {
            lp.width = cardW;
            lp.gravity = gravity;
            lp.topMargin = topMargin;
            lp.setMarginStart(edgeMargin);
            lp.setMarginEnd(edgeMargin);
            container.setLayoutParams(lp);
        }

        String geom = "slot=" + slotIdx + " right=" + isRight + " row=" + visualRow
                + " qac=" + qacTopPx + "/" + qacH + " top=" + topMargin;
        if (!geom.equals(sLastLoggedGeom)) {
            sLastLoggedGeom = geom;
            Log.i(LOG_TAG, "Positioned edge-dock card: " + geom);
        }
    }

    private static int dp(Context ctx, int value) {
        float density = ctx.getResources().getDisplayMetrics().density;
        return Math.round(value * density);
    }
}
