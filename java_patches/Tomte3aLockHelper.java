package com.google.android.patch.cameralooks;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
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

/**
 * Independent AE / AF / WB lock controls for Pixel Camera 11.3.
 *
 * - Renders 3 compact rounded pill buttons (AE, AF, WB) docked to the
 *   QuickAccessControls left or right side rail (configurable via
 *   pref_3a_lock_side_key: "left", "right", "off"; default "left").
 * - Viewfinder tap+hold toggles all 3 locks simultaneously with haptic feedback.
 * - Hooks CaptureRequest.Builder before build() in both Photo and Video modes.
 * - Auto-unlocks AF when camera/lens changes to prevent frozen focus across lenses.
 *
 * Zero inner classes. Pure ASCII.
 */
public final class Tomte3aLockHelper
        implements View.OnClickListener, View.OnLayoutChangeListener, Runnable {
    private static final String LOG_TAG = "Tomte3A";
    private static final String PATCH_KEY = "manual_3a_locks";
    private static final String PREF_SIDE = "pref_3a_lock_side_key";

    private static final String SLOT_LEFT_1 = "pref_quick_access_slot_left_1_id";
    private static final String SLOT_LEFT_2 = "pref_quick_access_slot_left_2_id";
    private static final String SLOT_RIGHT_1 = "pref_quick_access_slot_right_1_id";
    private static final String SLOT_RIGHT_2 = "pref_quick_access_slot_right_2_id";

    private static final String OVERLAY_TAG = "tomte_3a_lock_rail";
    private static final String QAC_CLASS_SUFFIX = ".QuickAccessControls";

    private static final int ID_AE = 0x7F0A0791;
    private static final int ID_AF = 0x7F0A0792;
    private static final int ID_WB = 0x7F0A0793;

    private static final int COLOR_UNLOCKED_BG = 0x73000000;
    private static final int COLOR_UNLOCKED_STROKE = 0x66FFFFFF;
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

    private static volatile float sLastFocusDistance = -1.0f;
    private static volatile float sLockedFocusDistance = -1.0f;
    private static volatile float sLastFocalLength = -1.0f;
    private static volatile String sLastCameraId;

    private static volatile WeakReference<Activity> sActivityRef;
    private static volatile WeakReference<LinearLayout> sContainerRef;
    private static volatile WeakReference<TextView> sAePillRef;
    private static volatile WeakReference<TextView> sAfPillRef;
    private static volatile WeakReference<TextView> sWbPillRef;
    private static volatile WeakReference<View> sQacViewRef;

    private Tomte3aLockHelper() {
    }

    // ---- Feature & pref helpers ----

    public static String getSideMode() {
        try {
            Object val = TomteInitHelper.getPrefEntry(PREF_SIDE);
            if (val instanceof CharSequence) {
                String s = val.toString().trim();
                if ("right".equalsIgnoreCase(s)) {
                    return "right";
                }
                if ("off".equalsIgnoreCase(s)) {
                    return "off";
                }
                if ("left".equalsIgnoreCase(s)) {
                    return "left";
                }
            }
        } catch (Throwable ignored) {
        }
        return "left";
    }

    public static boolean isFeatureEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_KEY)) {
                return false;
            }
            return !"off".equals(getSideMode());
        } catch (Throwable ignored) {
            return false;
        }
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
            if (!isFeatureEnabled()) {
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
                        int cafMode = TomteInitHelper.isVideoMode() ? 3 : 4;
                        builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(cafMode));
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
                float dist = sLockedFocusDistance;
                if (dist >= 0.0f) {
                    builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(0));
                    builder.set(CaptureRequest.LENS_FOCUS_DISTANCE, Float.valueOf(dist));
                }
                sPendingAfUnlock = false;
            } else if (sPendingAfUnlock) {
                int cafMode = TomteInitHelper.isVideoMode() ? 3 : 4;
                builder.set(CaptureRequest.CONTROL_AF_MODE, Integer.valueOf(cafMode));
                sPendingAfUnlock = false;
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "applyLocksToBuilder failed", t);
        }
    }

    // ---- Viewfinder long-press hook (smali/tlb.smali) ----

    public static boolean onViewfinderLongPress() {
        try {
            if (!isFeatureEnabled()) {
                return false;
            }
            boolean anyLocked = sAeLocked || sAfLocked || sWbLocked;
            if (anyLocked) {
                setAeLockedInternal(false);
                setAfLockedInternal(false);
                setWbLockedInternal(false);
            } else {
                setAeLockedInternal(true);
                setAfLockedInternal(true);
                setWbLockedInternal(true);
            }
            performHaptic(HapticFeedbackConstants.LONG_PRESS);
            scheduleUiRefresh();
            Log.i(LOG_TAG, anyLocked ? "Long-press unlocked all 3A" : "Long-press locked all 3A");
            return true;
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onViewfinderLongPress failed", t);
            return false;
        }
    }

    private static void setAeLockedInternal(boolean lock) {
        if (lock) {
            sAeLocked = true;
            sPendingAeUnlock = false;
        } else {
            if (sAeLocked) {
                sPendingAeUnlock = true;
            }
            sAeLocked = false;
        }
    }

    private static void setAfLockedInternal(boolean lock) {
        if (lock) {
            float d = sLastFocusDistance;
            if (d >= 0.0f) {
                sLockedFocusDistance = d;
                sAfLocked = true;
                sPendingAfUnlock = false;
            } else {
                Log.i(LOG_TAG, "AF lock requested before first focus distance result");
            }
        } else {
            if (sAfLocked) {
                sPendingAfUnlock = true;
            }
            sAfLocked = false;
            sLockedFocusDistance = -1.0f;
        }
    }

    private static void setWbLockedInternal(boolean lock) {
        if (lock) {
            sWbLocked = true;
            sPendingWbUnlock = false;
        } else {
            if (sWbLocked) {
                sPendingWbUnlock = true;
            }
            sWbLocked = false;
        }
    }

    private static void performHaptic(int feedbackConstant) {
        try {
            WeakReference<LinearLayout> ref = sContainerRef;
            View v = ref != null ? ref.get() : null;
            if (v != null) {
                v.performHapticFeedback(feedbackConstant);
            }
        } catch (Throwable ignored) {
        }
    }

    // ---- Activity lifecycle hooks (CameraActivity.smali) ----

    public static void onActivityResumed(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            sActivityRef = new WeakReference<Activity>(activity);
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

    // ---- UI attachment, styling & QuickAccessControls rail docking ----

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
            if (!isFeatureEnabled()) {
                container.setVisibility(View.GONE);
                return;
            }

            attachQacLayoutListener(content);
            updateContainerPosition(activity, content, container);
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
                setAeLockedInternal(!sAeLocked);
            } else if (id == ID_AF) {
                setAfLockedInternal(!sAfLocked);
            } else if (id == ID_WB) {
                setWbLockedInternal(!sWbLocked);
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

        LinearLayout container = new LinearLayout(activity);
        container.setTag(OVERLAY_TAG);
        container.setOrientation(LinearLayout.VERTICAL);
        container.setGravity(Gravity.CENTER_HORIZONTAL);
        container.setClickable(false);
        container.setFocusable(false);

        int gapPx = dp(activity, 8);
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
                ViewGroup.LayoutParams.WRAP_CONTENT,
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
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setIncludeFontPadding(false);
        tv.setClickable(true);
        tv.setFocusable(true);
        tv.setOnClickListener(INSTANCE);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                dp(activity, 40), dp(activity, 32));
        lp.topMargin = topMarginPx;
        tv.setLayoutParams(lp);
        return tv;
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
            tv.setAlpha(0.88f);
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

    private static void updateContainerPosition(Activity activity, ViewGroup content, LinearLayout container) {
        String side = getSideMode();
        boolean isRight = "right".equals(side);

        int activeSlots = countActiveSlotsForSide(activity, isRight);
        int contentH = content.getHeight();
        if (contentH <= 0) {
            contentH = activity.getResources().getDisplayMetrics().heightPixels;
        }

        int qacTopPx = dp(activity, 140);
        WeakReference<View> qacRef = sQacViewRef;
        View qac = qacRef != null ? qacRef.get() : null;
        if (qac != null && qac.isAttachedToWindow() && qac.getHeight() > 0) {
            int[] qacLoc = new int[2];
            int[] contentLoc = new int[2];
            qac.getLocationInWindow(qacLoc);
            content.getLocationInWindow(contentLoc);
            int relTop = qacLoc[1] - contentLoc[1];
            if (relTop > dp(activity, 80) && relTop < contentH / 2) {
                qacTopPx = relTop;
            }
        }

        int offsetBelowSlots;
        if (activeSlots >= 2) {
            offsetBelowSlots = dp(activity, 152);
        } else if (activeSlots == 1) {
            offsetBelowSlots = dp(activity, 92);
        } else {
            offsetBelowSlots = dp(activity, 32);
        }

        int minTop = dp(activity, 132);
        int maxTop = Math.max(minTop, contentH - dp(activity, 310));
        int topMargin = qacTopPx + offsetBelowSlots;
        if (topMargin < minTop) {
            topMargin = minTop;
        } else if (topMargin > maxTop) {
            topMargin = maxTop;
        }

        int edgeMargin = dp(activity, 12);
        int gravity = (isRight ? Gravity.END : Gravity.START) | Gravity.TOP;

        ViewGroup.LayoutParams rawLp = container.getLayoutParams();
        FrameLayout.LayoutParams lp;
        boolean created = false;
        if (rawLp instanceof FrameLayout.LayoutParams) {
            lp = (FrameLayout.LayoutParams) rawLp;
        } else {
            lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    gravity);
            created = true;
        }
        if (created
                || lp.gravity != gravity
                || lp.topMargin != topMargin
                || lp.getMarginStart() != edgeMargin
                || lp.getMarginEnd() != edgeMargin) {
            lp.gravity = gravity;
            lp.topMargin = topMargin;
            lp.setMarginStart(edgeMargin);
            lp.setMarginEnd(edgeMargin);
            container.setLayoutParams(lp);
        }
    }

    private static int countActiveSlotsForSide(Context ctx, boolean isRight) {
        try {
            SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(ctx);
            int s1 = sp.getInt(isRight ? SLOT_RIGHT_1 : SLOT_LEFT_1, -1);
            int s2 = sp.getInt(isRight ? SLOT_RIGHT_2 : SLOT_LEFT_2, -1);
            int count = 0;
            if (s1 >= 0) {
                count++;
            }
            if (s2 >= 0) {
                count++;
            }
            return count;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static int dp(Context ctx, int value) {
        float density = ctx.getResources().getDisplayMetrics().density;
        return Math.round(value * density);
    }
}
