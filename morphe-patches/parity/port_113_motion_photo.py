"""Apply the Pixel Camera 11.3 Motion Photo Suite (v1.3.2) bytecode hooks + shutter sound + RAW preview strip + 3A locks + extras.

All 6 features are independently gated via TomteInitHelper.isPatchEnabled(key):
  - motion_photo_audio
  - motion_photo_quality
  - motion_photo_length
  - motion_photo_stabilization
  - motion_photo_rapid_shots
  - motion_photo_continuous_metadata
"""

from pathlib import Path
import re
from shutil import copyfile

from port_113_features import HELPER, HELPER_PACKAGE, replace_once

HERE = Path(__file__).resolve().parent
MOTION_HELPER = f"L{HELPER_PACKAGE}/TomteMotionPhotoHelper;"
DNG_HELPER = f"L{HELPER_PACKAGE}/TomteDngHelper;"
LOCK_3A_HELPER = f"L{HELPER_PACKAGE}/Tomte3aLockHelper;"
EXTRAS_HELPER = f"L{HELPER_PACKAGE}/TomteCameraExtrasHelper;"

MOTION_PHOTO_FLAG_ROUTES = (
    ("camera.mts_4k", "motion_photo_quality", f"{MOTION_HELPER}->is4kEnabled()Z"),
    ("camera.micro_prestab", "motion_photo_stabilization", f"{MOTION_HELPER}->isStabilizationEnabled()Z"),
    ("camera.micro_ls_always_prestab", "motion_photo_stabilization", f"{MOTION_HELPER}->isStabilizationEnabled()Z"),
)

MOTION_PHOTO_CLASSES2_RELOCATE = (
    "ohi.smali",
    "oha.smali",
    "omz.smali",
    "omp.smali",
    "pux.smali",
    "qul.smali",
    "qva.smali",
    "qve.smali",
    "qdi.smali",
    "rxu.smali",
    "igs.smali",
    "myq.smali",
    "ngi.smali",
)


def build_motion_photo_flag_checks():
    """Return smali checks routing Motion Photo feature flags in ksv.{n,u}(Lkqi;)Z.

    Expects v0 to hold the non-null flag name String and v1 to be a free local.
    Falls through to :tomte_mp_flag_done for unrelated flags, and jumps to
    :check_other_capture_flags when a matching patch is disabled.
    """
    return (
        '    const-string v1, "camera.mts_4k"\n\n'
        "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_mp_flag_chk_stab\n\n"
        '    const-string v1, "motion_photo_quality"\n\n'
        f"    invoke-static {{v1}}, {HELPER}->isPatchEnabled(Ljava/lang/String;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :check_other_capture_flags\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->is4kEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    return v0\n\n"
        "    :tomte_mp_flag_chk_stab\n"
        '    const-string v1, "camera.micro_prestab"\n\n'
        "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :tomte_mp_flag_route_stab\n\n"
        '    const-string v1, "camera.micro_ls_always_prestab"\n\n'
        "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_mp_flag_done\n\n"
        "    :tomte_mp_flag_route_stab\n"
        '    const-string v1, "motion_photo_stabilization"\n\n'
        f"    invoke-static {{v1}}, {HELPER}->isPatchEnabled(Ljava/lang/String;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :check_other_capture_flags\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isStabilizationEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    return v0\n\n"
        "    :tomte_mp_flag_done\n"
        f"    invoke-static {{v0}}, {EXTRAS_HELPER}->isExtraHdrBlockedFlag(Ljava/lang/String;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_extras_flag_done\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :tomte_extras_flag_done\n"
    )


def patch_motion_photo_flags(decoded_or_path):
    """Inject Motion Photo flag routes into smali_classes2/ksv.smali (idempotent).

    Accepts either the decoded APK root Path or a direct Path to ksv.smali.
    """
    target = Path(decoded_or_path)
    ksv = target if target.is_file() else target / "smali_classes2/ksv.smali"
    source = ksv.read_text(encoding="utf-8")
    if ":tomte_mp_flag_chk_stab" in source or f"{MOTION_HELPER}->is4kEnabled()Z" in source:
        return

    anchor = "    if-eqz v0, :check_other_capture_flags\n\n"
    snippet = build_motion_photo_flag_checks()
    patched_count = 0
    for method_name in ("n", "u"):
        sig = f".method public final {method_name}(Lkqi;)Z\n"
        if sig not in source:
            raise ValueError(f"Missing 11.3 flag reader {method_name} in {ksv.name}")
        start = source.index(sig)
        end = source.index(".end method", start)
        body = source[start:end]
        if body.count(anchor) != 1:
            raise ValueError(
                f"Expected single null-guard anchor in ksv.{method_name}(Lkqi;)Z"
            )
        # Ensure .locals >= 2 (v0, v1 used by snippet).
        body = re.sub(
            r"(\.locals )([01])\n",
            r"\g<1>2\n",
            body,
            count=1,
        )
        body = body.replace(anchor, anchor + snippet, 1)
        source = source[:start] + body + source[end:]
        patched_count += 1

    if patched_count != 2:
        raise ValueError(f"Expected 2 patched methods in ksv.smali, got {patched_count}")
    ksv.write_text(source, encoding="utf-8")


def _install_helper(decoded):
    helper_dir = decoded / "smali_classes3" / HELPER_PACKAGE
    helper_dir.mkdir(parents=True, exist_ok=True)
    copyfile(HERE / "motion_photo_113.smali", helper_dir / "TomteMotionPhotoHelper.smali")
    copyfile(HERE / "dng_preview_113.smali", helper_dir / "TomteDngHelper.smali")
    copyfile(HERE / "lock_3a_113.smali", helper_dir / "Tomte3aLockHelper.smali")
    copyfile(HERE / "camera_extras_113.smali", helper_dir / "TomteCameraExtrasHelper.smali")


def _patch_audio(decoded):
    # 1. may.a: scale audio ring buffer eviction horizon with configured pre-shutter length.
    #    Stock 11.3 already passes AtomicBoolean(true) for Lmhn.b (v2) and 0x59682f00 (1.5s ns).
    replace_once(
        decoded / "smali/may.smali",
        "    new-instance v3, Lmhn;\n\n"
        "    const-wide/32 v4, 0x59682f00\n\n"
        "    invoke-direct {v3, v1, v2, v4, v5}, Lmhn;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;J)V",
        "    new-instance v3, Lmhn;\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->getPreShutterNs()J\n\n"
        "    move-result-wide v4\n\n"
        "    invoke-direct {v3, v1, v2, v4, v5}, Lmhn;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;J)V",
        ".method public final synthetic a()Ljava/lang/Object;",
    )

    # 2. oik.c: cache Lmig sampler and start immediately when Motion Photo audio is enabled.
    replace_once(
        decoded / "smali/oik.smali",
        "    invoke-direct {v2, v1, v0, p2, p1}, Luhf;-><init>(Lwrd;Laabu;Loin;Lwkk;)V\n\n"
        "    iput-object v2, p0, Loik;->n:Luhf;",
        "    invoke-direct {v2, v1, v0, p2, p1}, Luhf;-><init>(Lwrd;Laabu;Loin;Lwkk;)V\n\n"
        "    iput-object v2, p0, Loik;->n:Luhf;\n\n"
        "    iget-object v0, p0, Loik;->a:Lymt;\n\n"
        f"    invoke-static {{v0}}, {MOTION_HELPER}->onAudioSessionStart(Lymt;)V",
        ".method public final declared-synchronized c(Lwkk;Loin;)V",
    )

    # 3. oik.b: keep audio sampler warm between shots when Motion Photo audio is enabled.
    replace_once(
        decoded / "smali/oik.smali",
        "    if-ltz v1, :cond_3\n\n"
        "    invoke-virtual {v0}, Lymt;->c()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lmig;\n\n"
        "    invoke-virtual {v0}, Lmig;->b()V",
        "    if-ltz v1, :cond_3\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isAudioEnabled()Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :cond_3\n\n"
        "    invoke-virtual {v0}, Lymt;->c()Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Lmig;\n\n"
        "    invoke-virtual {v0}, Lmig;->b()V",
        ".method public final declared-synchronized b()V",
    )

    # 4. oik.close: immediately stop audio sampler outside monitor when Photo session closes.
    replace_once(
        decoded / "smali/oik.smali",
        "    monitor-exit p0\n\n"
        "    return-void",
        "    monitor-exit p0\n\n"
        "    iget-object v0, p0, Loik;->a:Lymt;\n\n"
        f"    invoke-static {{v0}}, {MOTION_HELPER}->onAudioSessionClose(Lymt;)V\n\n"
        "    return-void",
        ".method public final declared-synchronized close()V",
    )

    # 5. ojc.c: start/stop Lmig immediately on buffering state transitions (prevents Video mode mic conflicts).
    replace_once(
        decoded / "smali/ojc.smali",
        "    invoke-virtual {v1, v2}, Lmho;->b(Z)V\n\n"
        "    goto :goto_1",
        "    invoke-virtual {v1, v2}, Lmho;->b(Z)V\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->onAudioBufferingEnabled()V\n\n"
        "    goto :goto_1",
        ".method private final c()V",
    )
    replace_once(
        decoded / "smali/ojc.smali",
        "    invoke-virtual {v2, v1}, Lmho;->b(Z)V\n\n"
        "    :cond_3",
        "    invoke-virtual {v2, v1}, Lmho;->b(Z)V\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->onAudioBufferingDisabled()V\n\n"
        "    :cond_3",
        ".method private final c()V",
    )

    # 6. ohl.a: latch accelerometer tilt baseline & safety-net start of Lmig for regular Motion Photos (v7 == 0).
    replace_once(
        decoded / "smali/ohl.smali",
        "    if-eqz v7, :cond_6\n\n"
        "    iget-object v0, v1, Lohl;->z:Lomu;\n\n"
        "    iget-object v0, v0, Lomu;->d:Ljava/util/concurrent/atomic/AtomicBoolean;\n\n"
        "    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V\n\n"
        "    iget-object v0, v1, Lohl;->g:Lymt;",
        f"    invoke-static {{}}, {MOTION_HELPER}->onShutterTiltBaseline()V\n\n"
        "    if-nez v7, :tomte_mp_aud_ls\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->shouldStartRegularShotAudio()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_6\n\n"
        "    goto :tomte_mp_aud_start\n\n"
        "    :tomte_mp_aud_ls\n"
        "    iget-object v0, v1, Lohl;->z:Lomu;\n\n"
        "    iget-object v0, v0, Lomu;->d:Ljava/util/concurrent/atomic/AtomicBoolean;\n\n"
        "    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V\n\n"
        "    :tomte_mp_aud_start\n"
        "    iget-object v0, v1, Lohl;->g:Lymt;",
        ".method public final declared-synchronized a(Lreq;IZLymt;)Lohy;",
    )

    # 7. oin.e: route regular Motion Photo audio tail grace through helper (66,666 us; clamping handles exact A/V sync).
    oin = decoded / "smali/oin.smali"
    replace_once(
        oin,
        "    const-wide/32 v12, 0x1046a",
        f"    invoke-static {{v6}}, {MOTION_HELPER}->getAudioTailGraceUs(Z)J\n\n"
        "    move-result-wide v12",
        ".method public final e(J)Lxqp;",
    )

    # 8. oin.c: close audio track at clip END (not START) for regular Motion Photos when audio is enabled,
    #    AND clamp audio [startUs, endUs] to actual video keyframe start / last video frame PTS.
    oin_src = oin.read_text(encoding="utf-8")
    if "tomteClampAudioStartUs" not in oin_src:
        oin_helpers = (
            "\n\n.method private static tomteClampAudioStartUs(Loin;J)J\n"
            "    .locals 12\n\n"
            "    if-nez p0, :chk_vid\n\n"
            "    return-wide p1\n\n"
            "    :chk_vid\n"
            "    :try_start_0\n"
            "    iget-object v0, p0, Loin;->g:Loio;\n\n"
            "    instance-of v1, v0, Loiq;\n\n"
            "    if-nez v1, :is_oiq\n\n"
            "    return-wide p1\n\n"
            "    :is_oiq\n"
            "    check-cast v0, Loiq;\n\n"
            "    monitor-enter v0\n\n"
            "    :try_start_1\n"
            "    iget-wide v1, v0, Loiq;->h:J\n\n"
            "    const-wide/16 v3, 0x1\n\n"
            "    add-long/2addr v1, v3\n\n"
            "    iget-wide v5, v0, Loiq;->i:J\n\n"
            "    iget-object v7, v0, Loiq;->d:Ljava/util/HashMap;\n\n"
            "    :loop_kf\n"
            "    cmp-long v8, v1, v5\n\n"
            "    if-gez v8, :no_kf\n\n"
            "    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;\n\n"
            "    move-result-object v8\n\n"
            "    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
            "    move-result-object v8\n\n"
            "    check-cast v8, Laabu;\n\n"
            "    if-eqz v8, :next_kf\n\n"
            "    iget-object v8, v8, Laabu;->a:Ljava/lang/Object;\n\n"
            "    check-cast v8, Landroid/media/MediaCodec$BufferInfo;\n\n"
            "    if-eqz v8, :next_kf\n\n"
            "    iget-wide v9, v8, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J\n\n"
            "    cmp-long v11, v9, p1\n\n"
            "    if-ltz v11, :next_kf\n\n"
            "    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->flags:I\n\n"
            "    and-int/lit8 v8, v8, 0x1\n\n"
            "    if-eqz v8, :next_kf\n\n"
            "    monitor-exit v0\n\n"
            "    return-wide v9\n\n"
            "    :next_kf\n"
            "    add-long/2addr v1, v3\n\n"
            "    goto :loop_kf\n\n"
            "    :no_kf\n"
            "    monitor-exit v0\n"
            "    :try_end_1\n"
            "    .catchall {:try_start_1 .. :try_end_1} :catchall_0\n\n"
            "    return-wide p1\n\n"
            "    :catchall_0\n"
            "    move-exception v1\n\n"
            "    :try_start_2\n"
            "    monitor-exit v0\n"
            "    :try_end_2\n"
            "    .catchall {:try_start_2 .. :try_end_2} :catchall_0\n\n"
            "    :try_start_3\n"
            "    throw v1\n"
            "    :try_end_3\n"
            "    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0\n\n"
            "    :catch_0\n"
            "    return-wide p1\n"
            ".end method\n\n"
            ".method private static tomteClampAudioEndUs(Loin;JJ)J\n"
            "    .locals 6\n\n"
            "    if-nez p0, :chk_vid\n\n"
            "    return-wide p3\n\n"
            "    :chk_vid\n"
            "    :try_start_0\n"
            "    iget-object v0, p0, Loin;->g:Loio;\n\n"
            "    instance-of v1, v0, Loiq;\n\n"
            "    if-nez v1, :is_oiq\n\n"
            "    return-wide p3\n\n"
            "    :is_oiq\n"
            "    check-cast v0, Loiq;\n\n"
            "    monitor-enter v0\n\n"
            "    :try_start_1\n"
            "    iget-wide v1, v0, Loiq;->f:J\n\n"
            "    cmp-long v3, v1, p1\n\n"
            "    if-ltz v3, :use_stock\n\n"
            "    cmp-long v3, v1, p3\n\n"
            "    if-gez v3, :use_stock\n\n"
            "    monitor-exit v0\n\n"
            "    return-wide v1\n\n"
            "    :use_stock\n"
            "    monitor-exit v0\n"
            "    :try_end_1\n"
            "    .catchall {:try_start_1 .. :try_end_1} :catchall_0\n\n"
            "    return-wide p3\n\n"
            "    :catchall_0\n"
            "    move-exception v1\n\n"
            "    :try_start_2\n"
            "    monitor-exit v0\n"
            "    :try_end_2\n"
            "    .catchall {:try_start_2 .. :try_end_2} :catchall_0\n\n"
            "    :try_start_3\n"
            "    throw v1\n"
            "    :try_end_3\n"
            "    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0\n\n"
            "    :catch_0\n"
            "    return-wide p3\n"
            ".end method\n"
        )
        oin.write_text(oin_src.rstrip() + oin_helpers, encoding="utf-8")
    replace_once(
        oin,
        "    iget-object v6, p0, Loin;->h:Loio;\n\n"
        "    iget-object v7, v3, Loil;->b:Lyyo;\n\n"
        "    invoke-virtual {v7}, Lyyo;->g()Ljava/lang/Comparable;\n\n"
        "    move-result-object v7\n\n"
        "    check-cast v7, Ljava/lang/Long;\n\n"
        "    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J\n\n"
        "    move-result-wide v7\n\n"
        "    invoke-interface {v6, v5, v7, v8}, Loio;->e(Lwkk;J)Loip;",
        "    iget-object v6, p0, Loin;->h:Loio;\n\n"
        "    iget-object v7, v3, Loil;->b:Lyyo;\n\n"
        "    invoke-virtual {v7}, Lyyo;->g()Ljava/lang/Comparable;\n\n"
        "    move-result-object v7\n\n"
        "    check-cast v7, Ljava/lang/Long;\n\n"
        "    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J\n\n"
        "    move-result-wide v7\n\n"
        "    invoke-static {p0, v7, v8}, Loin;->tomteClampAudioStartUs(Loin;J)J\n\n"
        "    move-result-wide v7\n\n"
        "    invoke-interface {v6, v5, v7, v8}, Loio;->e(Lwkk;J)Loip;",
        ".method public final c()V",
    )
    replace_once(
        oin,
        "    iget-object v5, v3, Loil;->i:Loip;\n\n"
        "    if-eqz v5, :cond_d\n\n"
        "    iget-boolean v6, v3, Loil;->e:Z\n\n"
        "    if-eqz v6, :cond_c\n\n"
        "    iget-object v6, v3, Loil;->b:Lyyo;\n\n"
        "    invoke-virtual {v6}, Lyyo;->h()Ljava/lang/Comparable;\n\n"
        "    move-result-object v6\n\n"
        "    check-cast v6, Ljava/lang/Long;\n\n"
        "    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J\n\n"
        "    move-result-wide v6\n\n"
        "    invoke-virtual {v5, v6, v7, v4}, Loip;->a(JZ)V",
        "    iget-object v5, v3, Loil;->i:Loip;\n\n"
        "    if-eqz v5, :cond_d\n\n"
        "    iget-boolean v6, v3, Loil;->e:Z\n\n"
        "    if-nez v6, :tomte_oin_aud_close_end\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->shouldKeepAudioForRegularShot()Z\n\n"
        "    move-result v6\n\n"
        "    if-eqz v6, :cond_c\n\n"
        "    :tomte_oin_aud_close_end\n"
        "    iget-object v6, v3, Loil;->b:Lyyo;\n\n"
        "    invoke-virtual {v6}, Lyyo;->h()Ljava/lang/Comparable;\n\n"
        "    move-result-object v6\n\n"
        "    check-cast v6, Ljava/lang/Long;\n\n"
        "    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J\n\n"
        "    move-result-wide v6\n\n"
        "    iget-object v8, v3, Loil;->b:Lyyo;\n\n"
        "    invoke-virtual {v8}, Lyyo;->g()Ljava/lang/Comparable;\n\n"
        "    move-result-object v8\n\n"
        "    check-cast v8, Ljava/lang/Long;\n\n"
        "    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J\n\n"
        "    move-result-wide v8\n\n"
        "    invoke-static {p0, v8, v9, v6, v7}, Loin;->tomteClampAudioEndUs(Loin;JJ)J\n\n"
        "    move-result-wide v6\n\n"
        "    invoke-virtual {v5, v6, v7, v4}, Loip;->a(JZ)V",
        ".method public final c()V",
    )


def _patch_quality(decoded):
    onm = decoded / "smali/onm.smali"
    replace_once(
        onm,
        "    :goto_0\n"
        "    return-object p0",
        "    :goto_0\n"
        f"    invoke-static {{p0, p1}}, {MOTION_HELPER}->overrideSize(Landroid/util/Size;Z)Landroid/util/Size;\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0",
        ".method public static b(ZZZ)Landroid/util/Size;",
    )
    replace_once(
        onm,
        "    :goto_0\n"
        "    return p0",
        "    :goto_0\n"
        f"    invoke-static {{p0}}, {MOTION_HELPER}->overrideBitrate(I)I\n\n"
        "    move-result p0\n\n"
        "    return p0",
        ".method public static c(Lksv;ZZ)I",
    )

    # Regular Motion Photo video encoder MediaFormat (hardcoded 12 Mbps in oko.b).
    oko = decoded / "smali/oko.smali"
    replace_once(
        oko,
        "    const v2, 0xb71b00\n\n"
        "    const v3, 0x3e6eeeef\n\n"
        "    invoke-static/range {v1 .. v6}, Lonm;->a(Landroid/util/Size;IFLjava/lang/String;ZZ)Landroid/media/MediaFormat;",
        f"    invoke-static {{v1}}, {MOTION_HELPER}->overrideMotionPhotoSize(Landroid/util/Size;)Landroid/util/Size;\n\n"
        "    move-result-object v1\n\n"
        "    const v2, 0xb71b00\n\n"
        f"    invoke-static {{v2}}, {MOTION_HELPER}->overrideBitrate(I)I\n\n"
        "    move-result v2\n\n"
        "    const v3, 0x3e6eeeef\n\n"
        "    invoke-static/range {v1 .. v6}, Lonm;->a(Landroid/util/Size;IFLjava/lang/String;ZZ)Landroid/media/MediaFormat;",
        ".method public final b()Landroid/media/MediaFormat;",
    )

    # Shared regular Motion Photo Size provider (max.smali $cid=8 / :pswitch_b).
    max_smali = decoded / "smali/max.smali"
    replace_once(
        max_smali,
        "    :goto_5\n"
        "    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\n"
        "    return-object v3",
        "    :goto_5\n"
        "    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\n"
        f"    invoke-static {{v3}}, {MOTION_HELPER}->overrideMotionPhotoSize(Landroid/util/Size;)Landroid/util/Size;\n\n"
        "    move-result-object v3\n\n"
        "    return-object v3",
        ".method public final synthetic a()Ljava/lang/Object;",
    )


def _patch_length(decoded):
    omz = decoded / "smali_classes2/omz.smali"
    replace_once(
        omz,
        "    const-wide/32 v2, -0x16e360",
        f"    invoke-static {{}}, {MOTION_HELPER}->getNegPreShutterUs()J\n\n"
        "    move-result-wide v2",
        ".method public final b()J",
    )
    replace_once(
        omz,
        "    const-wide/32 v13, -0x59682f00",
        f"    invoke-static {{}}, {MOTION_HELPER}->getNegPreShutterNs()J\n\n"
        "    move-result-wide v13",
        ".method public final b()J",
    )
    replace_once(
        omz,
        "    const-wide/32 v6, 0x59682f00",
        f"    invoke-static {{}}, {MOTION_HELPER}->getPostShutterNs()J\n\n"
        "    move-result-wide v6",
        ".method private final f(Lqsz;)Lymt;",
    )
    replace_once(
        decoded / "smali/ohv.smali",
        "    const-wide/32 v3, -0x16e360",
        f"    invoke-static {{}}, {MOTION_HELPER}->getNegPreShutterUs()J\n\n"
        "    move-result-wide v3",
        ".method public final hU()V",
    )
    replace_once(
        decoded / "smali/ohl.smali",
        "    const-wide/32 v2, 0x59682f00",
        f"    invoke-static {{}}, {MOTION_HELPER}->getPostShutterNs()J\n\n"
        "    move-result-wide v2",
        ".method public constructor <init>(",
    )
    replace_once(
        decoded / "smali/odk.smali",
        "    const-wide/32 v1, 0x59682f00",
        f"    invoke-static {{}}, {MOTION_HELPER}->getPostShutterNs()J\n\n"
        "    move-result-wide v1",
        ".method public final a(Ljava/lang/Object;)V",
    )
    replace_once(
        decoded / "smali_classes2/omp.smali",
        "    const-wide/32 v6, 0x2dc6c0",
        f"    invoke-static {{}}, {MOTION_HELPER}->getTotalMaxUs()J\n\n"
        "    move-result-wide v6",
        ".method public final declared-synchronized d()V",
    )
    replace_once(
        decoded / "smali/msd.smali",
        "    const-wide/32 v6, 0x2dc6c0",
        f"    invoke-static {{}}, {MOTION_HELPER}->getTotalMaxUs()J\n\n"
        "    move-result-wide v6",
        ".method public final close()V",
    )
    replace_once(
        decoded / "smali/ojt.smali",
        "    const-wide/32 v1, 0x2dc6c0",
        f"    invoke-static {{}}, {MOTION_HELPER}->getTotalMaxUs()J\n\n"
        "    move-result-wide v1",
        ".method public constructor <init>(",
    )
    # Scale YUV/raw pre-shutter video ring buffer (stock 45 frames = ~1.5s @ 30fps) to match pre-shutter length.
    replace_once(
        decoded / "smali/oml.smali",
        "    sget-object v4, Ltfc;->b:Ltfc;\n\n"
        "    const/16 v5, 0x2d",
        "    sget-object v4, Ltfc;->b:Ltfc;\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->getPreShutterFrames()I\n\n"
        "    move-result v5",
        ".method public final synthetic a()Ljava/lang/Object;",
    )


def _patch_rapid_shots(decoded):
    # 1. odk.a case 12: skip MV_BUTTON_MASH cancellation when rapid retention is enabled.
    replace_once(
        decoded / "smali/odk.smali",
        "    sget-object v2, Lona;->r:Lona;\n\n"
        "    invoke-virtual {p0, p1, v0, v1, v2}, Lomz;->c(Lomw;JLona;)V\n\n"
        "    return-void",
        "    sget-object v2, Lona;->r:Lona;\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isRapidRetentionEnabled()Z\n\n"
        "    move-result v3\n\n"
        "    if-nez v3, :tomte_skip_mash\n\n"
        "    invoke-virtual {p0, p1, v0, v1, v2}, Lomz;->c(Lomw;JLona;)V\n\n"
        "    :tomte_skip_mash\n"
        "    return-void",
        ".method public final a(Ljava/lang/Object;)V",
    )

    # 2. ohl.a: skip timestamp-overlap skip branch so rapid consecutive shots still get clips.
    replace_once(
        decoded / "smali/ohl.smali",
        "    cmp-long v0, v11, v13\n\n"
        "    if-lez v0, :cond_a\n\n"
        "    iget-object v0, v1, Lohl;->r:Luwc;",
        "    cmp-long v0, v11, v13\n\n"
        "    if-lez v0, :cond_a\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isRapidRetentionEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_a\n\n"
        "    iget-object v0, v1, Lohl;->r:Luwc;",
        ".method public final declared-synchronized a(Lreq;IZLymt;)Lohy;",
    )

    # 3. omz.c: for normal Motion Photos (this.z == 1), finalize instead of cancelling on
    #    STATIC_SCENE_OR_NO_BETTER_FRAME / START_TOO_CLOSE_TO_SHUTTER / TOO_SHORT.
    omz = decoded / "smali_classes2/omz.smali"
    replace_once(
        omz,
        "    :cond_9\n"
        "    if-eqz v0, :cond_a\n\n"
        "    if-nez v1, :cond_a\n\n"
        "    sget-object p0, Lomn;->d:Lomn;",
        "    :cond_9\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isRapidRetentionEnabled()Z\n\n"
        "    move-result v6\n\n"
        "    if-eqz v6, :tomte_omz_stock_cancel\n\n"
        "    cmp-long v6, v3, p2\n\n"
        "    if-gtz v6, :tomte_omz_finish\n\n"
        "    const-wide/32 v6, 0x8235\n\n"
        "    add-long v3, p2, v6\n\n"
        "    :tomte_omz_finish\n"
        "    invoke-interface {p1, v3, v4, p4}, Lomw;->b(JLona;)V\n\n"
        "    goto :goto_4\n\n"
        "    :tomte_omz_stock_cancel\n"
        "    if-eqz v0, :cond_a\n\n"
        "    if-nez v1, :cond_a\n\n"
        "    sget-object p0, Lomn;->d:Lomn;",
        ".method public final c(Lomw;JLona;)V",
    )

    # 4. omz.b: bypass Lonh auto-trimming loop when custom length or rapid-shot retention is active.
    replace_once(
        omz,
        "    :cond_1\n"
        "    iget-object v11, p0, Lomz;->m:Ljava/util/List;",
        "    :cond_1\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->shouldDisableAutoTrim()Z\n\n"
        "    move-result v11\n\n"
        "    if-eqz v11, :tomte_b_trim\n\n"
        "    goto :cond_3\n\n"
        "    :tomte_b_trim\n"
        "    iget-object v11, p0, Lomz;->m:Ljava/util/List;",
        ".method public final b()J",
    )

    # 5. olq.onSensorChanged: feed accelerometer gz into TomteMotionPhotoHelper (zero extra SensorListeners).
    olq = decoded / "smali/olq.smali"
    sensor_call = f"{MOTION_HELPER}->onSensorEvent(Landroid/hardware/SensorEvent;)V"
    if sensor_call not in olq.read_text(encoding="utf-8"):
        replace_once(
            olq,
            "    .locals 3\n\n"
            "    iget-boolean v0, p0, Lolq;->q:Z",
            "    .locals 3\n\n"
            f"    invoke-static {{p1}}, {sensor_call}\n\n"
            "    iget-boolean v0, p0, Lolq;->q:Z",
            ".method public final onSensorChanged(Landroid/hardware/SensorEvent;)V",
        )

    # 6. omz.f: bypass unsigned 2D Lonh auto-trimming post-shutter; when motion_photo_tilt_stop is enabled,
    #    stop ONLY on directional downward tilt (preserves horizontal left-right pans & flat-lay shots).
    replace_once(
        omz,
        "    :cond_1\n"
        "    iget-object p0, p0, Lomz;->m:Ljava/util/List;",
        "    :cond_1\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->shouldDisableAutoTrim()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_f_trim\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->shouldStopOnTilt()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_f_skip_all\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->isDownwardTiltDetected()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :tomte_f_skip_all\n\n"
        "    sget-object p0, Lona;->c:Lona;\n\n"
        "    invoke-static {p0}, Lymt;->j(Ljava/lang/Object;)Lymt;\n\n"
        "    move-result-object p0\n\n"
        "    goto :goto_0\n\n"
        "    :tomte_f_skip_all\n"
        "    sget-object p0, Lylm;->a:Lylm;\n\n"
        "    goto :goto_0\n\n"
        "    :tomte_f_trim\n"
        "    iget-object p0, p0, Lomz;->m:Ljava/util/List;",
        ".method private final f(Lqsz;)Lymt;",
    )


def _patch_continuous_metadata(decoded):
    # 1. ohl.<init>: rotate session UUID when a new Photo session opens.
    replace_once(
        decoded / "smali/ohl.smali",
        "    sget-object p0, Lkqt;->a:Lkqi;\n\n"
        "    return-void",
        "    sget-object p0, Lkqt;->a:Lkqi;\n\n"
        f"    invoke-static {{}}, {MOTION_HELPER}->rotateSessionId()V\n\n"
        "    return-void",
        ".method public constructor <init>(",
    )

    # 2. oha.run: snapshot active sessionId onto each Lohk at capture start (avoids async rotation race).
    replace_once(
        decoded / "smali_classes2/oha.smali",
        "    invoke-direct/range {v0 .. v23}, Lohk;-><init>(Lrfe;Lreq;Lomw;Lret;Lojj;JLzwb;JILpci;Lpch;Lpcf;Loiv;Lzwb;Lzwb;Lzwb;Lwkh;ZLzvp;Lzwb;Lymt;)V",
        "    invoke-direct/range {v0 .. v23}, Lohk;-><init>(Lrfe;Lreq;Lomw;Lret;Lojj;JLzwb;JILpci;Lpch;Lpcf;Loiv;Lzwb;Lzwb;Lzwb;Lwkh;ZLzvp;Lzwb;Lymt;)V\n\n"
        f"    invoke-static {{v0}}, {MOTION_HELPER}->bindSessionId(Ljava/lang/Object;)V",
        ".method public final run()V",
    )

    # 3. ohi.b: read package-private Lohk.d/e inside default-package Lohi helper to avoid IllegalAccessError.
    ohi = decoded / "smali_classes2/ohi.smali"
    ohi_helper = (
        "\n\n.method private static tomteWriteContinuousMeta(Lhat;Lohk;)V\n"
        "    .locals 8\n\n"
        "    if-eqz p0, :cond_ret\n\n"
        "    if-eqz p1, :cond_ret\n\n"
        "    :try_start_0\n"
        "    iget-object v0, p1, Lohk;->d:Lojj;\n\n"
        "    if-eqz v0, :cond_ret\n\n"
        "    invoke-virtual {v0}, Lojj;->a()Lojj;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :cond_ret\n\n"
        "    iget-wide v1, v0, Lojj;->c:J\n\n"
        "    iget-wide v3, v0, Lojj;->d:J\n\n"
        "    iget-wide v5, p1, Lohk;->e:J\n\n"
        f"    invoke-static {{p1}}, {MOTION_HELPER}->getSessionIdFor(Ljava/lang/Object;)Ljava/lang/String;\n\n"
        "    move-result-object v7\n\n"
        "    move-object v0, p0\n\n"
        f"    invoke-static/range {{v0 .. v7}}, {MOTION_HELPER}->writeContinuousMetadata(Lhat;JJJLjava/lang/String;)V\n"
        "    :try_end_0\n"
        "    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0\n\n"
        "    goto :goto_ret\n\n"
        "    :catch_0\n"
        "    move-exception v0\n\n"
        '    const-string v1, "TomteMP"\n\n'
        '    const-string v2, "tomteWriteContinuousMeta failed"\n\n'
        "    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I\n\n"
        "    :cond_ret\n"
        "    :goto_ret\n"
        "    return-void\n"
        ".end method\n"
    )
    ohi_source = ohi.read_text(encoding="utf-8")
    if "tomteWriteContinuousMeta" not in ohi_source:
        ohi.write_text(ohi_source.rstrip() + ohi_helper, encoding="utf-8")

    # MP v2 branch (:goto_3)
    replace_once(
        ohi,
        "    :goto_3\n"
        "    invoke-static {v12, v14, v5, v0, v4}, Lwhu;->G(Ltpw;Lhat;Lhat;Lwje;Ljava/io/OutputStream;)V",
        "    :goto_3\n"
        "    invoke-static {v14, v2}, Lohi;->tomteWriteContinuousMeta(Lhat;Lohk;)V\n\n"
        "    invoke-static {v12, v14, v5, v0, v4}, Lwhu;->G(Ltpw;Lhat;Lhat;Lwje;Ljava/io/OutputStream;)V",
        ".method public final b(Ljava/lang/Object;)V",
    )
    # Legacy MV v1 branch (before Long.valueOf(v9, v10) overwrites v9!)
    replace_once(
        ohi,
        '    const-string v11, "MicroVideoPresentationTimestampUs"\n\n'
        "    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;",
        "    invoke-static {v14, v2}, Lohi;->tomteWriteContinuousMeta(Lhat;Lohk;)V\n\n"
        '    const-string v11, "MicroVideoPresentationTimestampUs"\n\n'
        "    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;",
        ".method public final b(Ljava/lang/Object;)V",
    )


def _patch_photo_stabilization(decoded):
    """Hook TomteInitHelper.applyPhotoIspToBuilder to enforce 3-way Motion Photo stabilization."""
    init_helper = decoded / "smali_classes3" / HELPER_PACKAGE / "TomteInitHelper.smali"
    if not init_helper.exists():
        return
    source = init_helper.read_text(encoding="utf-8")
    call = f"{MOTION_HELPER}->applyPhotoStabilization(Landroid/hardware/camera2/CaptureRequest$Builder;)V"
    if call in source:
        return
    sig = ".method public static applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V"
    if sig not in source:
        return
    start = source.index(sig)
    end = source.index(".end method", start)
    body = source[start:end]
    pattern = r"(:cond_3\n+)(    return-void\n)"
    replacement = rf"\g<1>    invoke-static {{p0}}, {call}\n\n\g<2>"
    new_body, count = re.subn(pattern, replacement, body, count=1)
    if count != 1:
        raise ValueError("Expected single :cond_3 return-void anchor in applyPhotoIspToBuilder")
    init_helper.write_text(source[:start] + new_body + source[end:], encoding="utf-8")


def patch_shutter_sound(decoded):
    """Unlock Camera sounds toggle on Japanese / regional SKUs when disable_shutter_sound is enabled."""
    vac = Path(decoded) / "smali/vac.smali"
    source = vac.read_text(encoding="utf-8")
    if '"disable_shutter_sound"' in source:
        return
    replace_once(
        vac,
        "    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I",
        '    const-string v0, "disable_shutter_sound"\n\n'
        f"    invoke-static {{v0}}, {HELPER}->isPatchEnabled(Ljava/lang/String;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stock_shutter\n\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n\n"
        "    :cond_stock_shutter\n"
        "    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I",
        ".method public final i()Z",
    )


def patch_raw_preview_strip(decoded):
    """Strip embedded IFD0 JPEG preview from saved DNGs when remove_raw_preview is enabled."""
    phb = Path(decoded) / "smali/phb.smali"
    source = phb.read_text(encoding="utf-8")
    call = f"{DNG_HELPER}->stripEmbeddedPreview(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;"
    if call in source:
        return
    replace_once(
        phb,
        "    :try_start_22\n"
        "    move-object v5, v0\n\n"
        "    check-cast v5, Ljava/nio/ByteBuffer;\n\n"
        "    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->hasArray()Z",
        "    :try_start_22\n"
        "    move-object v5, v0\n\n"
        "    check-cast v5, Ljava/nio/ByteBuffer;\n\n"
        f"    invoke-static {{v5}}, {call}\n\n"
        "    move-result-object v0\n\n"
        "    move-object v5, v0\n\n"
        "    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->hasArray()Z",
        ".method public final run()V",
    )


def patch_3a_locks(decoded):
    """Apply v1.2.6 AE/AF/WB lock hooks: Quick Access placeholder (Locx.g), live Lvec dispatch, native yellow circle sync."""
    decoded = Path(decoded)

    # 1. smali_classes2/pux.smali: register Locx.g ("AE / AF / WB Lock", ic_afae_lock_24px) in Lpux.a & supported list.
    pux = decoded / "smali_classes2/pux.smali"
    pux_src = pux.read_text(encoding="utf-8")
    if "tomteEnsureInMap" not in pux_src:
        pux_helpers = (
            "\n\n.method private static tomteEnsureInMap()V\n"
            "    .locals 5\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->isPatchEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :cond_check\n\n"
            "    return-void\n\n"
            "    :cond_check\n"
            "    sget-object v0, Lpux;->a:Ljava/util/Map;\n\n"
            "    sget-object v1, Locx;->g:Locx;\n\n"
            "    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z\n\n"
            "    move-result v2\n\n"
            "    if-eqz v2, :cond_add\n\n"
            "    return-void\n\n"
            "    :cond_add\n"
            "    new-instance v2, Ljava/util/LinkedHashMap;\n\n"
            "    invoke-direct {v2, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->resolveTitleResId()I\n\n"
            "    move-result v0\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->getLockIconResId()I\n\n"
            "    move-result v3\n\n"
            "    new-instance v4, Lpva;\n\n"
            "    invoke-direct {v4, v1, v0, v3}, Lpva;-><init>(Locx;II)V\n\n"
            "    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n\n"
            "    sput-object v2, Lpux;->a:Ljava/util/Map;\n\n"
            "    return-void\n"
            ".end method\n\n"
            ".method private static tomteAddToSupported(Ljava/util/List;)V\n"
            "    .locals 2\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->isPatchEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :cond_do\n\n"
            "    return-void\n\n"
            "    :cond_do\n"
            "    sget-object v0, Lpux;->a:Ljava/util/Map;\n\n"
            "    sget-object v1, Locx;->g:Locx;\n\n"
            "    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lpva;\n\n"
            "    if-eqz v0, :cond_ret\n\n"
            "    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z\n\n"
            "    move-result v1\n\n"
            "    if-nez v1, :cond_ret\n\n"
            "    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n\n"
            "    :cond_ret\n"
            "    return-void\n"
            ".end method\n"
        )
        pux.write_text(pux_src.rstrip() + pux_helpers, encoding="utf-8")
        replace_once(
            pux,
            "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n"
            "    iput-object p1, p0, Lpux;->e:Lrgt;",
            "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n"
            "    invoke-static {}, Lpux;->tomteEnsureInMap()V\n\n"
            "    iput-object p1, p0, Lpux;->e:Lrgt;",
            ".method public constructor <init>(Lrgt;Lrgt;Lksv;Z)V",
        )
        replace_once(
            pux,
            "    :cond_7\n"
            "    new-instance p3, Ljava/util/ArrayList;",
            "    :cond_7\n"
            "    invoke-static {v0}, Lpux;->tomteAddToSupported(Ljava/util/List;)V\n\n"
            "    new-instance p3, Ljava/util/ArrayList;",
            ".method public constructor <init>(Lrgt;Lrgt;Lksv;Z)V",
        )

    # 2. smali_classes2/qul.smali: emit placeholder Lqum for Locx.g in both Photo & Video (bypassing Locq.F).
    qul = decoded / "smali_classes2/qul.smali"
    qul_src = qul.read_text(encoding="utf-8")
    if "tomteCreate3aPlaceholder" not in qul_src:
        qul_helper = (
            "\n\n.method private static tomteCreate3aPlaceholder()Lqum;\n"
            "    .locals 12\n\n"
            "    new-instance v0, Lqum;\n\n"
            "    sget-object v1, Locx;->g:Locx;\n\n"
            "    new-instance v2, Ltbi;\n\n"
            "    invoke-direct {v2}, Ltbi;-><init>()V\n\n"
            "    new-instance v3, Lxof;\n\n"
            "    invoke-direct {v3}, Lxof;-><init>()V\n\n"
            "    const/4 v4, 0x1\n\n"
            "    const-string v5, \"\"\n\n"
            "    invoke-static {v5}, Laeji;->a(Ljava/lang/Object;)Laejh;\n\n"
            "    move-result-object v5\n\n"
            "    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-static {v6}, Laeji;->a(Ljava/lang/Object;)Laejh;\n\n"
            "    move-result-object v6\n\n"
            "    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-static {v7}, Laeji;->a(Ljava/lang/Object;)Laejh;\n\n"
            "    move-result-object v7\n\n"
            "    const/4 v8, 0x0\n\n"
            "    const/4 v9, 0x0\n\n"
            "    const/4 v10, 0x0\n\n"
            "    const/4 v11, 0x0\n\n"
            "    invoke-direct/range {v0 .. v11}, Lqum;-><init>(Locx;Ltbi;Lxof;ILaejf;Laejf;Laejf;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ladwy;)V\n\n"
            "    return-object v0\n"
            ".end method\n"
        )
        qul.write_text(qul_src.rstrip() + qul_helper, encoding="utf-8")
        replace_once(
            qul,
            "    check-cast v4, Locx;\n\n"
            "    invoke-direct {v0}, Lqul;->n()Ljava/util/Map;",
            "    check-cast v4, Locx;\n\n"
            "    sget-object v5, Locx;->g:Locx;\n\n"
            "    if-ne v4, v5, :tomte_not_3a_slot\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->isPatchEnabled()Z\n\n"
            "    move-result v5\n\n"
            "    if-eqz v5, :cond_0\n\n"
            "    invoke-static {}, Lqul;->tomteCreate3aPlaceholder()Lqum;\n\n"
            "    move-result-object v6\n\n"
            "    goto :cond_b\n\n"
            "    :tomte_not_3a_slot\n"
            "    invoke-direct {v0}, Lqul;->n()Ljava/util/Map;",
            ".method private final m(Ljava/util/List;Z)Lyuu;",
        )
    # Trigger UI attach/refresh + direct slot reporting whenever Lqul.g() resolves left/right rails.
    qul_slot_helper = (
        "\n\n.method private tomteInjectVideo3aForSide(Ljava/util/List;Z)Ljava/util/List;\n"
        "    .locals 5\n\n"
        f"    invoke-static {{}}, {LOCK_3A_HELPER}->isPatchEnabled()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :chk_present\n\n"
        "    return-object p1\n\n"
        "    :chk_present\n"
        "    sget-object v0, Locx;->g:Locx;\n\n"
        "    if-eqz p1, :mk_list\n\n"
        "    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :mk_list\n\n"
        "    return-object p1\n\n"
        "    :mk_list\n"
        "    if-eqz p2, :left_keys\n\n"
        "    sget-object v1, Lrgo;->bI:Lrhe;\n\n"
        "    sget-object v2, Lrgo;->bJ:Lrhe;\n\n"
        "    goto :read_slots\n\n"
        "    :left_keys\n"
        "    sget-object v1, Lrgo;->bG:Lrhe;\n\n"
        "    sget-object v2, Lrgo;->bH:Lrhe;\n\n"
        "    :read_slots\n"
        "    invoke-direct {p0, v1}, Lqul;->j(Lrhe;)Locx;\n\n"
        "    move-result-object v1\n\n"
        "    const/4 v3, -0x1\n\n"
        "    if-ne v1, v0, :chk_slot2\n\n"
        "    const/4 v3, 0x0\n\n"
        "    goto :do_insert\n\n"
        "    :chk_slot2\n"
        "    invoke-direct {p0, v2}, Lqul;->j(Lrhe;)Locx;\n\n"
        "    move-result-object v2\n\n"
        "    if-ne v2, v0, :do_insert\n\n"
        "    const/4 v3, 0x1\n\n"
        "    :do_insert\n"
        "    if-gez v3, :copy_and_add\n\n"
        "    return-object p1\n\n"
        "    :copy_and_add\n"
        "    new-instance v4, Ljava/util/ArrayList;\n\n"
        "    if-eqz p1, :empty_list\n\n"
        "    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V\n\n"
        "    goto :insert_idx\n\n"
        "    :empty_list\n"
        "    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V\n\n"
        "    :insert_idx\n"
        "    invoke-interface {v4}, Ljava/util/List;->size()I\n\n"
        "    move-result v1\n\n"
        "    if-le v3, v1, :idx_ok\n\n"
        "    move v3, v1\n\n"
        "    :idx_ok\n"
        "    invoke-interface {v4, v3, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V\n\n"
        "    return-object v4\n"
        ".end method\n\n"
        ".method private static tomteReportAssignedSlot(Ljava/util/List;Ljava/util/List;)V\n"
        "    .locals 4\n\n"
        "    sget-object v0, Locx;->g:Locx;\n\n"
        "    const/4 v1, -0x1\n\n"
        "    const/4 v2, 0x0\n\n"
        "    if-eqz p0, :chk_right\n\n"
        "    invoke-interface {p0, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
        "    move-result v3\n\n"
        "    if-ltz v3, :chk_right\n\n"
        "    move v1, v3\n\n"
        "    goto :report\n\n"
        "    :chk_right\n"
        "    if-eqz p1, :report\n\n"
        "    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I\n\n"
        "    move-result v3\n\n"
        "    if-ltz v3, :report\n\n"
        "    move v1, v3\n\n"
        "    const/4 v2, 0x1\n\n"
        "    :report\n"
        f"    invoke-static {{v2, v1}}, {LOCK_3A_HELPER}->onQuickAccessSlotsResolved(ZI)V\n\n"
        "    return-void\n"
        ".end method\n"
    )
    qul_now = qul.read_text(encoding="utf-8")
    if "tomteReportAssignedSlot" not in qul_now:
        qul.write_text(qul_now.rstrip() + qul_slot_helper, encoding="utf-8")
        replace_once(
            qul,
            "    :goto_0\n"
            "    iget-object v5, p0, Lqul;->k:Laejh;",
            "    :goto_0\n"
            "    invoke-direct {p0, v2, v4}, Lqul;->tomteInjectVideo3aForSide(Ljava/util/List;Z)Ljava/util/List;\n\n"
            "    move-result-object v2\n\n"
            "    invoke-direct {p0, v0, v3}, Lqul;->tomteInjectVideo3aForSide(Ljava/util/List;Z)Ljava/util/List;\n\n"
            "    move-result-object v0\n\n"
            "    invoke-static {v2, v0}, Lqul;->tomteReportAssignedSlot(Ljava/util/List;Ljava/util/List;)V\n\n"
            "    iget-object v5, p0, Lqul;->k:Laejh;",
            ".method public final g(J)V",
        )
    qul_upd_call = f"{LOCK_3A_HELPER}->onQuickAccessUpdated()V"
    if qul_upd_call not in qul.read_text(encoding="utf-8"):
        replace_once(
            qul,
            "    invoke-virtual {v5, v0}, Laejh;->e(Ljava/lang/Object;)V\n\n"
            "    iget-object v0, p0, Lqul;->p:Ladvq;",
            "    invoke-virtual {v5, v0}, Laejh;->e(Ljava/lang/Object;)V\n\n"
            f"    invoke-static {{}}, {qul_upd_call}\n\n"
            "    iget-object v0, p0, Lqul;->p:Ladvq;",
            ".method public final g(J)V",
        )

    # 3. smali/qxj.smali: keep reserved layout box for Locx.g while skipping background fill & slider draw.
    qxj = decoded / "smali/qxj.smali"
    qxj_src = qxj.read_text(encoding="utf-8")
    if "tomteIs3aPlaceholder" not in qxj_src:
        qxj_helper = (
            "\n\n.method private static tomteIs3aPlaceholder(Lqum;)Z\n"
            "    .locals 2\n\n"
            "    if-eqz p0, :cond_no\n\n"
            "    iget-object v0, p0, Lqum;->a:Locx;\n\n"
            "    sget-object v1, Locx;->g:Locx;\n\n"
            "    if-ne v0, v1, :cond_no\n\n"
            f"    invoke-static {{}}, {LOCK_3A_HELPER}->isPatchEnabled()Z\n\n"
            "    move-result v0\n\n"
            "    return v0\n\n"
            "    :cond_no\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n"
            ".end method\n"
        )
        qxj.write_text(qxj_src.rstrip() + qxj_helper, encoding="utf-8")
        replace_once(
            qxj,
            "    invoke-static {v3, v6, v7}, Lwo;->an(Lcla;J)Lcla;",
            "    invoke-static/range {p2 .. p2}, Lqxj;->tomteIs3aPlaceholder(Lqum;)Z\n\n"
            "    move-result v4\n\n"
            "    if-eqz v4, :tomte_qxj_bg_stock\n\n"
            "    const-wide/16 v6, 0x0\n\n"
            "    :tomte_qxj_bg_stock\n"
            "    invoke-static {v3, v6, v7}, Lwo;->an(Lcla;J)Lcla;",
            ".method public static final i(Lsqb;Lsqb;Lqum;ZLcaw;ZZZLadxj;FFFLbza;II)V",
        )
        replace_once(
            qxj,
            "    invoke-static/range {v14 .. v27}, Lufz;->cQ(Ltbi;Lxof;FFFLcaw;Lcaw;Lcaw;ZZLbza;III)V",
            "    invoke-static/range {p2 .. p2}, Lqxj;->tomteIs3aPlaceholder(Lqum;)Z\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_qxj_skip_cq\n\n"
            "    invoke-static/range {v14 .. v27}, Lufz;->cQ(Ltbi;Lxof;FFFLcaw;Lcaw;Lcaw;ZZLbza;III)V\n\n"
            "    :tomte_qxj_skip_cq",
            ".method public static final i(Lsqb;Lsqb;Lqum;ZLcaw;ZZZLadxj;FFFLbza;II)V",
        )

    # 4. smali_classes2/qva.smali: hide our pills whenever any Quick Access slider is expanded.
    qva = decoded / "smali_classes2/qva.smali"
    expanded_call = f"{LOCK_3A_HELPER}->onQuickAccessSliderExpanded(Z)V"
    if expanded_call not in qva.read_text(encoding="utf-8"):
        replace_once(
            qva,
            "    iget-object v2, v2, Lqup;->e:Locx;\n\n"
            "    if-nez v2, :cond_5",
            "    iget-object v2, v2, Lqup;->e:Locx;\n\n"
            "    if-eqz v2, :tomte_qva_collapsed\n\n"
            "    const/4 v3, 0x1\n\n"
            "    goto :tomte_qva_notify\n\n"
            "    :tomte_qva_collapsed\n"
            "    const/4 v3, 0x0\n\n"
            "    :tomte_qva_notify\n"
            f"    invoke-static {{v3}}, {expanded_call}\n\n"
            "    if-nez v2, :cond_5",
            ".method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
        )

    # 5. smali_classes2/qve.smali: make Locx.g placeholder non-interactive so touches reach our pills.
    qve = decoded / "smali_classes2/qve.smali"
    qve_src = qve.read_text(encoding="utf-8")
    if "Locx;->g:Locx;" not in qve_src:
        replace_once(
            qve,
            "    iget-boolean v0, p0, Lqve;->a:Z",
            "    iget-object v0, p0, Lqve;->d:Lqum;\n\n"
            "    iget-object v0, v0, Lqum;->a:Locx;\n\n"
            "    sget-object v1, Locx;->g:Locx;\n\n"
            "    if-ne v0, v1, :tomte_qve_stock\n\n"
            "    sget-object p0, Ladtr;->a:Ladtr;\n\n"
            "    return-object p0\n\n"
            "    :tomte_qve_stock\n"
            "    iget-boolean v0, p0, Lqve;->a:Z",
            ".method public final invoke(Lcvr;Ladvm;)Ljava/lang/Object;",
        )

    # 6. smali/vgg.smali: register live Lvec session right after Object.<init>() (before p0 is reused).
    vgg = decoded / "smali/vgg.smali"
    live_call = f"{LOCK_3A_HELPER}->registerLiveSession(Ljava/lang/Object;)V"
    if live_call not in vgg.read_text(encoding="utf-8"):
        replace_once(
            vgg,
            "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n"
            "    iput-object p1, p0, Lvgg;->b:Lvie;",
            "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n"
            f"    invoke-static {{p0}}, {live_call}\n\n"
            "    iput-object p1, p0, Lvgg;->b:Lvie;",
            ".method public constructor <init>(Lvie;Lvgi;Lvft;Lxof;Lvfo;Lvfk;Lvhb;Lvhf;Luul;Ljava/util/concurrent/Executor;Lvcm;Lvhe;Lvqi;Lwde;Lvfx;Lvbh;Lvge;)V",
        )

    # 7. smali/tk.smali: keep AE/AF/WB locks applied on CaptureRequest.Builder rebuilds (Photo & Video).
    tk = decoded / "smali/tk.smali"
    apply_call = f"{LOCK_3A_HELPER}->applyLocksToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V"
    if apply_call not in tk.read_text(encoding="utf-8"):
        replace_once(
            tk,
            "    invoke-virtual {v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;",
            f"    invoke-static {{v8}}, {apply_call}\n\n"
            "    invoke-virtual {v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;",
            ".method public final synthetic a(ZLjava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Laaas;Ljava/util/List;)Ltj;",
        )

    # 8. smali/qsz.smali: report cameraId, LENS_FOCUS_DISTANCE, and LENS_FOCAL_LENGTH for AF lock & lens-switch unlock.
    qsz = decoded / "smali/qsz.smali"
    frame_call = f"{LOCK_3A_HELPER}->onFrameResult(Ljava/lang/String;FF)V"
    if frame_call not in qsz.read_text(encoding="utf-8"):
        replace_once(
            qsz,
            "    iput-object v13, v0, Lqsz;->d:Landroid/graphics/Point;\n\n"
            "    return-void",
            "    iput-object v13, v0, Lqsz;->d:Landroid/graphics/Point;\n\n"
            "    iget-object v1, v0, Lqsz;->a:Ljava/lang/String;\n\n"
            "    iget v2, v0, Lqsz;->l:F\n\n"
            "    iget v3, v0, Lqsz;->k:F\n\n"
            f"    invoke-static {{v1, v2, v3}}, {frame_call}\n\n"
            "    return-void",
            ".method private constructor <init>(Lvow;ILandroid/graphics/Rect;Ljava/lang/String;Landroid/graphics/Rect;JJF)V",
        )

    # 9. FocusIndicatorView.smali: preserve native tap+hold yellow lock circle (tlb.smali untouched!) and sync state.
    fiv = decoded / "smali/com/google/android/apps/camera/focusindicator/FocusIndicatorView.smali"
    reg_fiv_call = f"{LOCK_3A_HELPER}->registerFocusIndicator(Ljava/lang/Object;)V"
    if reg_fiv_call not in fiv.read_text(encoding="utf-8"):
        replace_once(
            fiv,
            "    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->onFinishInflate()V",
            "    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->onFinishInflate()V\n\n"
            f"    invoke-static {{p0}}, {reg_fiv_call}",
            ".method protected final onFinishInflate()V",
        )
    sync_fiv_call = f"{LOCK_3A_HELPER}->onNativeFocusLockChanged(Z)V"
    if sync_fiv_call not in fiv.read_text(encoding="utf-8"):
        replace_once(
            fiv,
            "    if-eq v1, p1, :cond_4\n\n"
            "    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;",
            "    if-eq v1, p1, :cond_4\n\n"
            f"    invoke-static {{p1}}, {sync_fiv_call}\n\n"
            "    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;",
            ".method public final y(Z)V",
        )

    # 10. CameraActivity.smali: attach/refresh pills on resume (before p0 is clobbered to Lksv) and hide on pause.
    ca = decoded / "smali/com/google/android/apps/camera/activity/main/CameraActivity.smali"
    resume_call = f"{LOCK_3A_HELPER}->onActivityResumed(Landroid/app/Activity;)V"
    if resume_call not in ca.read_text(encoding="utf-8"):
        replace_once(
            ca,
            "    iget-object p0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->v:Lksv;\n\n"
            "    invoke-static {p0}, Lrql;->p(Lksv;)V",
            f"    invoke-static {{p0}}, {resume_call}\n\n"
            "    iget-object p0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;->v:Lksv;\n\n"
            "    invoke-static {p0}, Lrql;->p(Lksv;)V",
            ".method protected final onResume()V",
        )
    pause_call = f"{LOCK_3A_HELPER}->onActivityPaused(Landroid/app/Activity;)V"
    if pause_call not in ca.read_text(encoding="utf-8"):
        replace_once(
            ca,
            "    invoke-super {p0}, Lihv;->onPause()V",
            f"    invoke-static {{p0}}, {pause_call}\n\n"
            "    invoke-super {p0}, Lihv;->onPause()V",
            ".method protected onPause()V",
        )


    # 11. smali/qgv.smali: keep manual Focus slider working smoothly while AF is locked.
    qgv = decoded / "smali/qgv.smali"
    focus_call = f"{LOCK_3A_HELPER}->onManualFocusChanged(F)V"
    if focus_call not in qgv.read_text(encoding="utf-8"):
        replace_once(
            qgv,
            "    :cond_8\n"
            "    iget p0, p1, Lqhg;->b:F\n\n"
            "    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;",
            "    :cond_8\n"
            "    iget p0, p1, Lqhg;->b:F\n\n"
            f"    invoke-static {{p0}}, {focus_call}\n\n"
            "    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;",
            ".method public final apply(Ljava/lang/Object;)Ljava/lang/Object;",
        )


def patch_camera_extras(decoded):
    """Apply v1.3.0 extras: brightness offset mode, disable face brightening, extra HDR+ denoise, video AudioSource."""
    decoded = Path(decoded)

    # 1. Brightness exposure offset mode (odl.smali + qdi.smali + rxu.smali: skip AE lock when dragging Brightness slider).
    qdi_call = f"{EXTRAS_HELPER}->isBrightnessOffsetModeEnabled()Z"
    odl = decoded / "smali/odl.smali"
    if qdi_call not in odl.read_text(encoding="utf-8"):
        replace_once(
            odl,
            "    .locals 1\n\n"
            "    iget-boolean v0, p0, Lodl;->c:Z",
            "    .locals 1\n\n"
            "    if-eqz p1, :tomte_odl_stock\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_odl_stock\n\n"
            "    return-void\n\n"
            "    :tomte_odl_stock\n"
            "    iget-boolean v0, p0, Lodl;->c:Z",
            ".method public final c(Z)V",
        )

    qdi = decoded / "smali_classes2/qdi.smali"
    if qdi_call not in qdi.read_text(encoding="utf-8"):
        replace_once(
            qdi,
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lqdi;->a:Ljhz;",
            "    .locals 2\n\n"
            "    if-eqz p1, :tomte_qdi_stock\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_qdi_stock\n\n"
            "    return-void\n\n"
            "    :tomte_qdi_stock\n"
            "    iget-object v0, p0, Lqdi;->a:Ljhz;",
            ".method public final a(Z)V",
        )

    rxu = decoded / "smali_classes2/rxu.smali"
    if qdi_call not in rxu.read_text(encoding="utf-8"):
        replace_once(
            rxu,
            "    .locals 4\n\n"
            "    iget-object v0, p0, Lrxu;->b:Lrxw;",
            "    .locals 4\n\n"
            "    if-eqz p1, :tomte_rxu_stock\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_rxu_stock\n\n"
            "    return-void\n\n"
            "    :tomte_rxu_stock\n"
            "    iget-object v0, p0, Lrxu;->b:Lrxw;",
            ".method public final a(Z)V",
        )

    # 1b. Slider controllers write Boolean.TRUE directly to Lpfy.a (wired to CaptureRequest.CONTROL_AE_LOCK
    #     via Losb.$cid=4), bypassing qdi/rxu. Guard those direct writes while keeping Lodl.c(true) and
    #     leaving tap/long-press AE/AF lock handlers (pxd/pxg/rxv) untouched.
    odi = decoded / "smali/odi.smali"
    if qdi_call not in odi.read_text(encoding="utf-8"):
        replace_once(
            odi,
            "    iget-object p2, p0, Lodi;->w:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V",
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_odi_skip_ae_lock\n\n"
            "    iget-object p2, p0, Lodi;->w:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V\n\n"
            "    goto :tomte_odi_ae_done\n\n"
            "    :tomte_odi_skip_ae_lock\n"
            "    iget-object p2, p0, Lodi;->f:Lelq;\n\n"
            "    const/high16 v0, 0x3f000000    # 0.5f\n\n"
            "    cmpl-float v0, p1, v0\n\n"
            "    if-eqz v0, :tomte_odi_rst_off\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    goto :tomte_odi_rst_set\n\n"
            "    :tomte_odi_rst_off\n"
            "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    :tomte_odi_rst_set\n"
            "    invoke-virtual {p2, v0}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odi_ae_done",
            ".method public final r(FZLtcl;)V",
        )
    if "tomte_odi_v_stock" not in odi.read_text(encoding="utf-8"):
        replace_once(
            odi,
            "    .locals 4\n\n"
            "    iget-object v0, p0, Lodi;->n:Lodl;",
            "    .locals 4\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_odi_v_stock\n\n"
            "    iget-object v0, p0, Lodi;->f:Lelq;\n\n"
            "    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-virtual {v0, v1}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odi_v_stock\n"
            "    iget-object v0, p0, Lodi;->n:Lodl;",
            ".method private final v()V",
        )

    odu = decoded / "smali/odu.smali"
    if qdi_call not in odu.read_text(encoding="utf-8"):
        replace_once(
            odu,
            "    iget-object p2, p0, Lodu;->x:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V",
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_odu_skip_ae_lock\n\n"
            "    iget-object p2, p0, Lodu;->x:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V\n\n"
            "    goto :tomte_odu_ae_done\n\n"
            "    :tomte_odu_skip_ae_lock\n"
            "    iget-object p2, p0, Lodu;->h:Lelq;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-virtual {p2, v0}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odu_ae_done",
            ".method public final r(FZLtcl;)V",
        )
    if "tomte_odu_v_stock" not in odu.read_text(encoding="utf-8"):
        replace_once(
            odu,
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lodu;->q:Lodl;",
            "    .locals 2\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_odu_v_stock\n\n"
            "    iget-object v0, p0, Lodu;->h:Lelq;\n\n"
            "    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-virtual {v0, v1}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odu_v_stock\n"
            "    iget-object v0, p0, Lodu;->q:Lodl;",
            ".method public final v()V",
        )

    odr = decoded / "smali/odr.smali"
    if qdi_call not in odr.read_text(encoding="utf-8"):
        replace_once(
            odr,
            "    iget-object p2, p0, Lodr;->o:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V",
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_odr_skip_ae_lock\n\n"
            "    iget-object p2, p0, Lodr;->o:Luwc;\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {p2, v0}, Luwc;->a(Ljava/lang/Object;)V\n\n"
            "    goto :tomte_odr_ae_done\n\n"
            "    :tomte_odr_skip_ae_lock\n"
            "    iget-object p2, p0, Lodr;->e:Lelq;\n\n"
            "    const/high16 v0, 0x3f000000    # 0.5f\n\n"
            "    cmpl-float v0, p1, v0\n\n"
            "    if-eqz v0, :tomte_odr_rst_off\n\n"
            "    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n"
            "    goto :tomte_odr_rst_set\n\n"
            "    :tomte_odr_rst_off\n"
            "    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    :tomte_odr_rst_set\n"
            "    invoke-virtual {p2, v0}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odr_ae_done",
            ".method public final t(FZLtcl;)V",
        )
    if "tomte_odr_v_stock" not in odr.read_text(encoding="utf-8"):
        replace_once(
            odr,
            "    .locals 3\n\n"
            "    iget-object v0, p0, Lodr;->u:Lodl;",
            "    .locals 3\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_odr_v_stock\n\n"
            "    iget-object v0, p0, Lodr;->e:Lelq;\n\n"
            "    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-virtual {v0, v1}, Lelq;->i(Ljava/lang/Object;)V\n\n"
            "    :tomte_odr_v_stock\n"
            "    iget-object v0, p0, Lodr;->u:Lodl;",
            ".method public final e()V",
        )

    # 1c. v1.3.4: Legacy DualEV (enable_twilight=false) emits frozen absolute TETs via
    #     ExperimentalKeys.REQUEST_LIVE_HDR_SETTINGS, hard-pinning exposure in the HAL even when
    #     CONTROL_AE_LOCK=false. Emit stock Twilight zero-TET payload [0,0,0,lux,0,0] while keeping
    #     CONTROL_AE_EXPOSURE_COMPENSATION active, stop clamping center EV 0 to -1, and suppress the
    #     misleading yellow AE-locked focus-ring icon in Ligs.a(true).
    pwf = decoded / "smali/pwf.smali"
    if qdi_call not in pwf.read_text(encoding="utf-8"):
        replace_once(
            pwf,
            "    const/4 v0, 0x0\n\n"
            "    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;\n\n"
            "    move-result-object v0\n\n"
            "    iget v1, p0, Lqcb;->b:F",
            "    const/4 v0, 0x0\n\n"
            "    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;\n\n"
            "    move-result-object v0\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_pwf_stock\n\n"
            "    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;\n\n"
            "    move-result-object v3\n\n"
            "    move-object v1, v0\n\n"
            "    move-object v2, v0\n\n"
            "    move-object v4, v0\n\n"
            "    move-object v5, v0\n\n"
            "    invoke-static/range {v0 .. v5}, Lyuu;->q(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lyuu;\n\n"
            "    move-result-object p0\n\n"
            "    return-object p0\n\n"
            "    :tomte_pwf_stock\n"
            "    iget v1, p0, Lqcb;->b:F",
            ".method public static b(Lqcb;F)Lyuu;",
        )

    qcc = decoded / "smali/qcc.smali"
    if qdi_call not in qcc.read_text(encoding="utf-8"):
        replace_once(
            qcc,
            "    if-nez p2, :cond_1\n\n"
            "    const/4 p2, -0x1\n\n"
            "    :cond_1\n"
            "    move v5, p2",
            "    if-nez p2, :cond_1\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result p1\n\n"
            "    if-nez p1, :cond_1\n\n"
            "    const/4 p2, -0x1\n\n"
            "    :cond_1\n"
            "    move v5, p2",
            ".method public final declared-synchronized a(FF)Lqcb;",
        )

    igs = decoded / "smali_classes2/igs.smali"
    if qdi_call not in igs.read_text(encoding="utf-8"):
        replace_once(
            igs,
            "    .locals 2\n\n"
            "    iget-object p0, p0, Ligs;->a:Ligu;",
            "    .locals 2\n\n"
            "    if-eqz p1, :tomte_igs_stock\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_igs_stock\n\n"
            "    return-void\n\n"
            "    :tomte_igs_stock\n"
            "    iget-object p0, p0, Ligs;->a:Ligu;",
            ".method public final a(Z)V",
        )

    # 1d. v1.3.7: Final Ligr.b (AE_LOCKED) writer in the entire APK:
    #     Lodi.r -> Locs.b -> Lkml($cid=13) -> Lkyb($cid=3) -> Llwi.h(true) writes
    #     Llwi.c = TRUE and pushes Ligr.b directly into Ligu.a -> Lifl.a -> Ligw.e().
    lwi = decoded / "smali/lwi.smali"
    if qdi_call not in lwi.read_text(encoding="utf-8"):
        replace_once(
            lwi,
            "    .locals 2\n\n"
            "    iget-object v0, p0, Llwi;->c:Luwc;",
            "    .locals 2\n\n"
            "    if-eqz p1, :tomte_lwi_stock\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_lwi_stock\n\n"
            "    return-void\n\n"
            "    :tomte_lwi_stock\n"
            "    iget-object v0, p0, Llwi;->c:Luwc;",
            ".method public final h(Z)V",
        )

    # Belt-and-suspenders: guard all 3 Ligw.e() (Ligr.b AE-only lock) calls in Lifl.a,
    # leaving long-press AF/AE lock (Ligr.d -> Ligw.f()) completely untouched.
    ifl = decoded / "smali/ifl.smali"
    if qdi_call not in ifl.read_text(encoding="utf-8"):
        replace_once(
            ifl,
            "    check-cast p0, Ligp;\n\n"
            "    iget-object p0, p0, Ligp;->h:Ligw;\n\n"
            "    invoke-interface {p0}, Ligw;->e()V\n\n"
            "    return-void",
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_ifl_skip_e1\n\n"
            "    check-cast p0, Ligp;\n\n"
            "    iget-object p0, p0, Ligp;->h:Ligw;\n\n"
            "    invoke-interface {p0}, Ligw;->e()V\n\n"
            "    :tomte_ifl_skip_e1\n"
            "    return-void",
            ".method public final a(Ljava/lang/Object;)V",
        )
        replace_once(
            ifl,
            "    if-eqz v0, :cond_9\n\n"
            "    invoke-interface {p0}, Ligw;->e()V\n\n"
            "    return-void",
            "    if-eqz v0, :cond_9\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :tomte_ifl_skip_e2\n\n"
            "    invoke-interface {p0}, Ligw;->e()V\n\n"
            "    :tomte_ifl_skip_e2\n"
            "    return-void",
            ".method public final a(Ljava/lang/Object;)V",
        )
        replace_once(
            ifl,
            "    :cond_11\n"
            "    invoke-interface {p0}, Ligw;->e()V",
            "    :cond_11\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-nez v0, :cond_12\n\n"
            "    invoke-interface {p0}, Ligw;->e()V",
            ".method public final a(Ljava/lang/Object;)V",
        )

    # 1e. v1.3.8: Persist Brightness/Shadows/EV offset across pan-away and tap-to-focus
    #     (only explicit Reset / drag back to 0.5f / mode switch clears Lpfy.b/c/d).
    pfy = decoded / "smali/pfy.smali"
    if qdi_call not in pfy.read_text(encoding="utf-8"):
        replace_once(
            pfy,
            "    .locals 2\n\n"
            "    iget-object v0, p0, Lpfy;->b:Luwc;",
            "    .locals 2\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :tomte_pfy_stock\n\n"
            "    iget-object v0, p0, Lpfy;->a:Luwc;\n\n"
            "    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n"
            "    invoke-interface {v0, v1}, Luwc;->a(Ljava/lang/Object;)V\n\n"
            "    return-void\n\n"
            "    :tomte_pfy_stock\n"
            "    iget-object v0, p0, Lpfy;->b:Luwc;",
            ".method public final a()V",
        )

    qcc_txt = qcc.read_text(encoding="utf-8")
    if "tomteHasActiveOffset()Z" not in qcc_txt:
        replace_once(
            qcc,
            "    iget-boolean v1, p0, Lqcc;->e:Z\n\n"
            "    if-nez v1, :cond_0\n\n"
            "    const/4 v1, 0x0\n\n"
            "    iput v1, p0, Lqcc;->k:I",
            "    iget-boolean v1, p0, Lqcc;->e:Z\n\n"
            "    if-nez v1, :cond_0\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_qcc_f_stock\n\n"
            "    invoke-direct {p0}, Lqcc;->tomteHasActiveOffset()Z\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_qcc_f_stock\n\n"
            "    goto :cond_0\n\n"
            "    :tomte_qcc_f_stock\n"
            "    const/4 v1, 0x0\n\n"
            "    iput v1, p0, Lqcc;->k:I",
            ".method public final declared-synchronized f()V",
        )
        replace_once(
            qcc,
            "    iget-boolean v1, p0, Lqcc;->e:Z\n\n"
            "    if-nez v1, :cond_0\n\n"
            "    invoke-virtual {p0}, Lqcc;->i()Z",
            "    iget-boolean v1, p0, Lqcc;->e:Z\n\n"
            "    if-nez v1, :cond_0\n\n"
            f"    invoke-static {{}}, {qdi_call}\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_qcc_g_stock\n\n"
            "    iget-object v1, p0, Lqcc;->v:Ljava/util/concurrent/atomic/AtomicBoolean;\n\n"
            "    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_qcc_g_stock\n\n"
            "    invoke-direct {p0}, Lqcc;->tomteHasActiveOffset()Z\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :tomte_qcc_g_stock\n\n"
            "    goto :cond_0\n\n"
            "    :tomte_qcc_g_stock\n"
            "    invoke-virtual {p0}, Lqcc;->i()Z",
            ".method public final declared-synchronized g()V",
        )
        helper_method = (
            "\n\n.method private final tomteHasActiveOffset()Z\n"
            "    .locals 3\n\n"
            "    const/4 v0, 0x0\n\n"
            "    iget-object p0, p0, Lqcc;->f:Lpfy;\n\n"
            "    if-nez p0, :cond_have_pfy\n\n"
            "    return v0\n\n"
            "    :cond_have_pfy\n"
            "    const/high16 v1, -0x40800000    # -1.0f\n\n"
            "    iget-object v2, p0, Lpfy;->c:Luwc;\n\n"
            "    if-eqz v2, :cond_chk_d\n\n"
            "    invoke-interface {v2}, Luwc;->d()Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    check-cast v2, Ljava/lang/Float;\n\n"
            "    if-eqz v2, :cond_chk_d\n\n"
            "    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F\n\n"
            "    move-result v2\n\n"
            "    cmpl-float v2, v2, v1\n\n"
            "    if-eqz v2, :cond_chk_d\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :cond_chk_d\n"
            "    iget-object p0, p0, Lpfy;->d:Luwc;\n\n"
            "    if-eqz p0, :cond_ret\n\n"
            "    invoke-interface {p0}, Luwc;->d()Ljava/lang/Object;\n\n"
            "    move-result-object p0\n\n"
            "    check-cast p0, Ljava/lang/Float;\n\n"
            "    if-eqz p0, :cond_ret\n\n"
            "    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F\n\n"
            "    move-result p0\n\n"
            "    cmpl-float p0, p0, v1\n\n"
            "    if-eqz p0, :cond_ret\n\n"
            "    const/4 v0, 0x1\n\n"
            "    :cond_ret\n"
            "    return v0\n"
            ".end method\n"
        )
        qcc.write_text(qcc.read_text(encoding="utf-8") + helper_method, encoding="utf-8")

    # 3. Disable automatic face brightening (HDR+ AeShotParams + PortraitRequest).
    aais = decoded / "smali/aais.smali"
    fb_float_call = f"{EXTRAS_HELPER}->overrideFaceBrighteningFloat(F)F"
    if fb_float_call not in aais.read_text(encoding="utf-8"):
        replace_once(
            aais,
            "    invoke-static {v11, v12, v1, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->AeShotParams_people_brightness_preference_set(JLcom/google/googlex/gcam/AeShotParams;F)V",
            f"    invoke-static {{v6}}, {fb_float_call}\n\n"
            "    move-result v6\n\n"
            "    invoke-static {v11, v12, v1, v6}, Lcom/google/googlex/gcam/GcamModuleJNI;->AeShotParams_people_brightness_preference_set(JLcom/google/googlex/gcam/AeShotParams;F)V",
            ".method public final C(Lvkq;Lcom/google/googlex/gcam/AeShotParams;Lvpd;FLandroid/util/Size;Z)V",
        )

    aes = decoded / "smali_classes3/com/google/googlex/gcam/AeShotParams.smali"
    fb_bool_call = f"{EXTRAS_HELPER}->overrideFaceBrighteningBool(Z)Z"
    if aes.exists() and fb_bool_call not in aes.read_text(encoding="utf-8"):
        replace_once(
            aes,
            "    invoke-static {v0, v1, p0, p1}, Lcom/google/googlex/gcam/GcamModuleJNI;->AeShotParams_relighting_expected_set(JLcom/google/googlex/gcam/AeShotParams;Z)V",
            f"    invoke-static {{p1}}, {fb_bool_call}\n\n"
            "    move-result p1\n\n"
            "    invoke-static {v0, v1, p0, p1}, Lcom/google/googlex/gcam/GcamModuleJNI;->AeShotParams_relighting_expected_set(JLcom/google/googlex/gcam/AeShotParams;Z)V",
            ".method public final l(Z)V",
        )

    myq = decoded / "smali_classes2/myq.smali"
    if fb_bool_call not in myq.read_text(encoding="utf-8"):
        replace_once(
            myq,
            "    invoke-static {v9, v10, v15, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_portrait_brightening_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V",
            f"    invoke-static {{v0}}, {fb_bool_call}\n\n"
            "    move-result v0\n\n"
            "    invoke-static {v9, v10, v15, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_enable_portrait_brightening_set(JLcom/google/googlex/gcam/PortraitRequest;Z)V",
            ".method public final accept(Ljava/lang/Object;)V",
        )

    ngi = decoded / "smali_classes2/ngi.smali"
    fb_int_call = f"{EXTRAS_HELPER}->overrideFaceBrighteningInt(I)I"
    if fb_int_call not in ngi.read_text(encoding="utf-8"):
        replace_once(
            ngi,
            "    invoke-static {v3, v4, v11, v7}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_relighting_option_set(JLcom/google/googlex/gcam/PortraitRequest;I)V",
            f"    invoke-static {{v7}}, {fb_int_call}\n\n"
            "    move-result v7\n\n"
            "    invoke-static {v3, v4, v11, v7}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_relighting_option_set(JLcom/google/googlex/gcam/PortraitRequest;I)V",
            ".method public final declared-synchronized close()V",
        )

    # 4. Extra HDR+ denoise / sharpening (PortraitRequest post-resample sharpening + ShotParams in TomteInitHelper).
    hdr_sharp_call = f"{EXTRAS_HELPER}->overrideExtraHdrSharpness(F)F"
    if hdr_sharp_call not in myq.read_text(encoding="utf-8"):
        replace_once(
            myq,
            "    invoke-static {v1, v2, v15, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_post_resample_sharpening_set(JLcom/google/googlex/gcam/PortraitRequest;F)V",
            f"    invoke-static {{v0}}, {hdr_sharp_call}\n\n"
            "    move-result v0\n\n"
            "    invoke-static {v1, v2, v15, v0}, Lcom/google/googlex/gcam/GcamModuleJNI;->PortraitRequest_post_resample_sharpening_set(JLcom/google/googlex/gcam/PortraitRequest;F)V",
            ".method public final accept(Ljava/lang/Object;)V",
        )

    init_helper = decoded / "smali_classes3" / HELPER_PACKAGE / "TomteInitHelper.smali"
    hdr_off_call = f"{EXTRAS_HELPER}->isExtraHdrDenoiseOffEnabled()Z"
    if init_helper.exists() and hdr_off_call not in init_helper.read_text(encoding="utf-8"):
        src = init_helper.read_text(encoding="utf-8")
        sig = ".method public static applyPhotoNoiseReduction(Lcom/google/googlex/gcam/ShotParams;Luhf;)V"
        if sig in src:
            start = src.index(sig)
            end = src.index(".end method", start)
            body = src[start:end]
            extra_shot_params = (
                "    :cond_7\n"
                "    if-eqz p0, :tomte_extra_hdr_ret\n\n"
                f"    invoke-static {{}}, {hdr_off_call}\n\n"
                "    move-result v0\n\n"
                "    if-eqz v0, :tomte_extra_hdr_ret\n\n"
                "    iget-wide v0, p0, Lcom/google/googlex/gcam/ShotParams;->a:J\n\n"
                "    const-wide/16 v2, 0x0\n\n"
                "    cmp-long v4, v0, v2\n\n"
                "    if-eqz v4, :tomte_extra_hdr_ret\n\n"
                "    const/4 v4, 0x0\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_shasta_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_shasta_force_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_motion_ef_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_downsample_by_2_before_merge_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_downsample1to2x_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_zoom_plus_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V\n\n"
                "    :tomte_extra_hdr_ret\n"
                "    return-void\n"
            )
            anchor = "    :cond_7\n    return-void\n"
            if body.count(anchor) == 1:
                body = body.replace(anchor, extra_shot_params, 1)
                init_helper.write_text(src[:start] + body + src[end:], encoding="utf-8")

    # 6. Video AudioSource selector (smali/qxj.smali Lqxj.Z(ILuwx)Lymt;).
    qxj = decoded / "smali/qxj.smali"
    aud_call = f"{EXTRAS_HELPER}->overrideVideoAudioSource(I)I"
    if aud_call not in qxj.read_text(encoding="utf-8"):
        replace_once(
            qxj,
            "    add-int/lit8 v3, p0, -0x1\n\n"
            "    const/4 v6, 0x2",
            "    add-int/lit8 v3, p0, -0x1\n\n"
            f"    invoke-static {{v3}}, {aud_call}\n\n"
            "    move-result v3\n\n"
            "    const/4 v6, 0x2",
            ".method public static final Z(ILuwx;)Lymt;",
        )


def patch_motion_photo(decoded):
    """Install all helper classes and apply Motion Photo, shutter, DNG, 3A lock, and v1.3.0 extra hooks."""
    decoded = Path(decoded)
    _install_helper(decoded)
    _patch_audio(decoded)
    _patch_quality(decoded)
    _patch_length(decoded)
    _patch_rapid_shots(decoded)
    _patch_continuous_metadata(decoded)
    _patch_photo_stabilization(decoded)
    patch_shutter_sound(decoded)
    patch_raw_preview_strip(decoded)
    patch_3a_locks(decoded)
    patch_camera_extras(decoded)
    # Wire ksv flag routes when patch_disabled_capture_features has already run.
    ksv = decoded / "smali_classes2/ksv.smali"
    if ksv.exists() and ":check_other_capture_flags" in ksv.read_text(encoding="utf-8"):
        patch_motion_photo_flags(ksv)
