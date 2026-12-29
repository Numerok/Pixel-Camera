#!/usr/bin/env python3
"""Build the Android 17 Pixel Camera 1.1.6 Morphe bundle (.mpp) and optional standalone Eng APK."""

import argparse
from base64 import b64decode
import hashlib
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile, ZipInfo

from port_113_features import (
    PORTRAIT_DEPTH_MODEL,
    PORTRAIT_DEPTH_POSTPROCESSOR,
    PORTRAIT_HAIR_MODEL,
    PORTRAIT_MATTING_MODEL,
    PORTRAIT_SEGMENTER,
    patch_camera_metadata,
    patch_capture,
    patch_compatibility_and_immersive,
    patch_content_provider_and_pro_and_creator,
    patch_looks,
    patch_native_flags,
    patch_portrait,
    patch_quick_access,
    patch_telephoto_portrait,
    patch_video,
    patch_zoom_and_focal_cycling,
    replace_once,
)
from port_113_motion_photo import MOTION_PHOTO_CLASSES2_RELOCATE, patch_motion_photo
from port_113_settings import patch_settings, patch_settings_resources


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PAYLOAD = "camera-11.3/"
STOCK_PACKAGE = "com.google.android.GoogleCamera"
MORPHE_PACKAGE = "com.google.android.GoogleCamera.morphe"
ENG_PACKAGE = "com.google.android.GoogleCameraEng"
STOCK_VERSION = "11.3.038.1025013078.20"
PATCH_VERSION = "1.3.8"
LOOKS_LIBRARY = "lib/arm64-v8a/libpropatcher.so"
DEX_DIRS = {
    "classes.dex": "smali",
    "classes2.dex": "smali_classes2",
    "classes3.dex": "smali_classes3",
    "classes4.dex": "smali_classes4",
}
PREBUILT_RESOURCES = (
    "AndroidManifest.xml",
    "resources.arsc",
    "res/layout/options_bottomsheet_tab.xml",
)


def patch_smali(decoded, package_name, fast_night_sight=False):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    camera.APKTOOL_DIR = str(decoded)
    camera.patch_disabled_capture_features("ksv", "kqi", "kqg", ("n", "u"), "rgt")

    patch_native_flags(decoded)
    patch_portrait(decoded)
    patch_quick_access(decoded)
    patch_camera_metadata(decoded)
    patch_looks(decoded, camera)
    patch_motion_photo(decoded)
    patch_capture(decoded)
    if fast_night_sight:
        patch_fast_night_sight(decoded)
    patch_video(decoded)
    patch_zoom_and_focal_cycling(decoded)
    patch_telephoto_portrait(decoded)
    patch_compatibility_and_immersive(decoded)
    patch_content_provider_and_pro_and_creator(decoded, package_name=package_name)
    patch_settings(decoded, STOCK_VERSION, PATCH_VERSION)

    # Stock classes2.dex is near the 64K method-reference limit. Move touched
    # classes into classes4.dex without changing any class descriptors.
    for name in (
        "rix.smali", "uyz.smali", "qzg.smali", "mjw.smali", "mka.smali", "mjs.smali", "jnt.smali", "qyx.smali",
        "jea.smali", "jeh.smali", "pij.smali", "ryz.smali", "ryi.smali",
        *MOTION_PHOTO_CLASSES2_RELOCATE,
    ):
        src = decoded / "smali_classes2" / name
        if src.exists():
            src.rename(decoded / "smali_classes4" / name)


def patch_fast_night_sight(decoded):
    path = decoded / "smali/mwt.smali"
    anchor = "    invoke-virtual {v8}, Lmtm;->a()Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;"
    replace_once(
        path,
        anchor,
        "    move-object/from16 v9, p3\n\n"
        "    invoke-static {v1, v8, v9}, Lmwt;->applyFastNightSightBudget(Lmzd;Lmtm;Lvpd;)V\n\n"
        + anchor,
        ".method public final h(Lmzd;Lvpi;Lvpd;",
    )
    with path.open("a", encoding="utf-8") as smali:
        smali.write("\n" + (HERE / "fast_night_sight_113.smali").read_text(encoding="utf-8"))


def distinguish_shadows_look(res_dir):
    labels = re.compile(
        r'<string name="(?P<name>sauce_shadows_label|sauce_label_content_description|manual_shadows|shadows)"'
        r'[^>]*>(?P<value>[^<]*)</string>'
    )
    english = re.compile(r"values(?:-en(?:-r[A-Z]{2})?|-b\+en(?:\+[^-]+)*)?")
    placeholder = re.compile(r"%1\$s|%s")
    for strings_xml in (res_dir / "res").glob("values*/strings.xml"):
        source = strings_xml.read_text(encoding="utf-8")
        entries = {match["name"]: match for match in labels.finditer(source)}
        look = entries.get("sauce_shadows_label")
        if look is None or all(look["value"] != entries[name]["value"]
                               for name in ("manual_shadows", "shadows") if name in entries):
            continue

        locale = strings_xml.parent.name
        if english.fullmatch(locale) and locale != "values-en-rXA":
            label = "Deep Shadows"
        elif template := entries.get("sauce_label_content_description"):
            label = placeholder.sub(lambda _: look["value"], template["value"], count=1)
            if label == template["value"]:
                continue
        else:
            continue
        start, end = look.span("value")
        strings_xml.write_text(source[:start] + label + source[end:], encoding="utf-8")


def patch_resources(res_dir):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    previous = camera.APKTOOL_DIR
    camera.APKTOOL_DIR = str(res_dir)
    try:
        camera.patch_app_name()
    finally:
        camera.APKTOOL_DIR = previous

    distinguish_shadows_look(res_dir)
    patch_settings_resources(res_dir / "res")

    styles_xml = res_dir / "res/values/styles.xml"
    if styles_xml.exists():
        styles = styles_xml.read_text(encoding="utf-8")
        target = '<style name="Theme.Camera" parent="@style/Theme.GoogleMaterial3.Dark.NoActionBar">'
        if target in styles and "android:windowLayoutInDisplayCutoutMode" not in styles:
            cutout = (
                '        <item name="android:windowLayoutInDisplayCutoutMode">@integer/m3c_window_layout_in_display_cutout_mode</item>\n'
                '        <item name="android:windowTranslucentStatus">false</item>\n'
            )
            styles_xml.write_text(styles.replace(target, target + "\n" + cutout, 1), encoding="utf-8")

    tab_xml = res_dir / "res/layout/options_bottomsheet_tab.xml"
    if tab_xml.exists():
        tab = tab_xml.read_text(encoding="utf-8")
        tab = tab.replace('android:layout_marginBottom="48.0dp"', 'android:layout_marginBottom="0.0dp"')
        tab_xml.write_text(tab, encoding="utf-8")

    yml = res_dir / "apktool.yml"
    if yml.exists():
        yml_text = yml.read_text(encoding="utf-8")
        yml_text = re.sub(r"minSdkVersion:\s*\d+", "minSdkVersion: 30", yml_text)
        yml_text = re.sub(r"targetSdkVersion:\s*\d+", "targetSdkVersion: 35", yml_text)
        yml.write_text(yml_text, encoding="utf-8")


def patch_manifest_for_package(manifest_path, target_package):
    content = manifest_path.read_text(encoding="utf-8")
    content = content.replace("    <queries>\n", """    <queries>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="content" android:mimeType="image/*"/>
        </intent>
""", 1)
    content = content.replace(f'package="{STOCK_PACKAGE}"', f'package="{target_package}"')
    content = content.replace(
        f'android:name="{STOCK_PACKAGE}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"',
        f'android:name="{target_package}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"',
    )
    content = content.replace(
        f'android:host="{STOCK_PACKAGE}"',
        f'android:host="{target_package}"',
    )
    for suffix in ("DebugContentProvider", "DbDebugDumper", "MetricsProvider", "fileprovider", "mlkitinitprovider"):
        content = content.replace(
            f'android:authorities="{STOCK_PACKAGE}.{suffix}"',
            f'android:authorities="{target_package}.{suffix}"',
        )
    content = content.replace(
        f'android:authorities="{STOCK_PACKAGE}"',
        f'android:authorities="{target_package}.search"',
    )

    if target_package == ENG_PACKAGE:
        content = content.replace(
            'android:authorities="com.google.android.apps.camera.specialtypes.SpecialTypesProvider"',
            f'android:authorities="{ENG_PACKAGE}.specialtypes.SpecialTypesProvider;com.google.android.apps.camera.specialtypes.SpecialTypesProviderEng" android:grantUriPermissions="true"',
        )
    else:
        content = content.replace(
            'android:authorities="com.google.android.apps.camera.specialtypes.SpecialTypesProvider"',
            f'android:authorities="{target_package}.specialtypes.SpecialTypesProvider" android:grantUriPermissions="true"',
        )

    content = content.replace('android:extractNativeLibs="false"', 'android:extractNativeLibs="true"')
    content = content.replace('android:requiredSplitTypes=""', "")
    content = content.replace('android:splitTypes=""', "")
    for meta in ("splits", "derived\\.apk\\.id"):
        content = re.sub(rf'<meta-data android:name="com\.android\.vending\.{meta}"[^>]*/>', "", content)
    for meta in ("source", "type"):
        content = re.sub(rf'<meta-data android:name="com\.android\.stamp\.{meta}"[^>]*/>', "", content)

    for alias in ("com.android.camera.CameraLauncher", "com.android.camera.CameraImageActivity"):
        plain = f'<activity-alias android:exported="true" android:name="{alias}"'
        if plain in content:
            content = content.replace(
                plain,
                f'<activity-alias android:exported="true" android:label="@string/app_name" android:name="{alias}"',
            )
    act = 'android:name="com.google.android.apps.camera.activity.main.CameraActivity"'
    if act in content and 'android:label="@string/app_name"' not in content.split(act)[0].split("<activity")[-1]:
        content = content.replace(act, f'android:label="@string/app_name" {act}')

    photos_visibility_alias = """        <activity-alias android:exported="true" android:icon="@mipmap/adaptiveproduct_pixelcamera" android:label="@string/app_name" android:name="com.android.camera.PhotosVisibilityAlias" android:targetActivity="com.google.android.apps.camera.activity.main.CameraActivity">
            <intent-filter>
                <action android:name="android.intent.action.ATTACH_DATA"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.SEND"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="image/*"/>
            </intent-filter>
        </activity-alias>"""
    if "PhotosVisibilityAlias" not in content and "</activity-alias>" in content:
        launcher_end = content.find("</activity-alias>") + len("</activity-alias>")
        content = content[:launcher_end] + "\n" + photos_visibility_alias + content[launcher_end:]

    lut_activity = '        <activity android:name="com.google.android.patch.cameralooks.TomteLutActivity" android:exported="false" android:theme="@android:style/Theme.DeviceDefault.NoActionBar"/>'
    if "com.google.android.patch.cameralooks.TomteLutActivity" not in content and "</application>" in content:
        content = content.replace("</application>", lut_activity + "\n    </application>", 1)

    content = re.sub(r'android:compileSdkVersion="[^"]*"', 'android:compileSdkVersion="35"', content)
    content = re.sub(r'android:compileSdkVersionCodename="[^"]*"', 'android:compileSdkVersionCodename="15"', content)
    content = re.sub(r'platformBuildVersionCode="[^"]*"', 'platformBuildVersionCode="35"', content)
    content = re.sub(r'platformBuildVersionName="[^"]*"', 'platformBuildVersionName="15"', content)
    manifest_path.write_text(content, encoding="utf-8")


def find_sdk_tool(name):
    import os
    sdk_roots = [Path.home() / "Library/Android/sdk"]
    for env_key in ("ANDROID_HOME", "ANDROID_SDK_ROOT"):
        env_val = os.environ.get(env_key)
        if env_val:
            sdk_roots.insert(0, Path(env_val))
    local_app = os.environ.get("LOCALAPPDATA")
    if local_app:
        sdk_roots.append(Path(local_app) / "Android/Sdk")
    for root in sdk_roots:
        for suffix in ("", ".exe", ".bat"):
            candidates = sorted((root / "build-tools").glob(f"*/{name}{suffix}"))
            if candidates:
                return str(candidates[-1])
    found = shutil.which(name)
    if not found:
        raise FileNotFoundError(f"Could not find {name} in PATH or Android SDK build-tools")
    return found


TDLT_MAGIC = b"TDLT"
TDLT_VERSION = 2
TDLT_COPY = 0x01
TDLT_INSERT = 0x02
TDLT_ADD = 0x03
TDLT_END = 0x00


def _match_forward(source, s_pos, target, t_pos):
    limit = min(len(source) - s_pos, len(target) - t_pos)
    matched = 0
    for step in (1024, 64, 8):
        while matched + step <= limit and source[s_pos + matched:s_pos + matched + step] == target[t_pos + matched:t_pos + matched + step]:
            matched += step
    while matched < limit and source[s_pos + matched] == target[t_pos + matched]:
        matched += 1
    return matched


def _extend_fuzzy_forward(source, s_pos, target, t_pos, slack=24):
    """Extend forward across low-mismatch runs (+1 match / -1 mismatch).

    Returns (length, mismatches) trimmed back to the peak score.
    """
    limit = min(len(source) - s_pos, len(target) - t_pos)
    score = 0
    best_score = 0
    best_len = 0
    mismatches = 0
    best_mismatches = 0
    i = 0
    while i < limit:
        # Fast-skip identical 64-byte chunks.
        if i + 64 <= limit and source[s_pos + i:s_pos + i + 64] == target[t_pos + i:t_pos + i + 64]:
            score += 64
            i += 64
            if score >= best_score:
                best_score = score
                best_len = i
                best_mismatches = mismatches
            continue
        if source[s_pos + i] == target[t_pos + i]:
            score += 1
            if score >= best_score:
                best_score = score
                best_len = i + 1
                best_mismatches = mismatches
        else:
            score -= 1
            mismatches += 1
            if best_score - score > slack:
                break
        i += 1
    return best_len, best_mismatches


def _extend_fuzzy_backward(source, s_pos, target, t_pos, lit_start, slack=24):
    """Extend backward into pending literals (+1 match / -1 mismatch).

    Returns (back_len, mismatches) trimmed back to the peak score.
    """
    limit = min(s_pos, t_pos - lit_start)
    score = 0
    best_score = 0
    best_len = 0
    mismatches = 0
    best_mismatches = 0
    i = 1
    while i <= limit:
        if source[s_pos - i] == target[t_pos - i]:
            score += 1
            if score >= best_score:
                best_score = score
                best_len = i
                best_mismatches = mismatches
        else:
            score -= 1
            mismatches += 1
            if best_score - score > slack:
                break
        i += 1
    return best_len, best_mismatches


def make_tdlt(source: bytes, target: bytes, block: int = 16, step: int = 8, max_bucket: int = 4, slack: int = 24) -> bytes:
    """Encode target relative to source using TDLT v2 (COPY + INSERT + fuzzy ADD)."""
    src_len = len(source)
    tgt_len = len(target)
    table = {}
    if src_len >= block:
        for off in range(0, src_len - block + 1, step):
            key = source[off:off + block]
            bucket = table.get(key)
            if bucket is None:
                table[key] = [off]
            elif len(bucket) < max_bucket:
                bucket.append(off)

    out = bytearray()
    out.extend(TDLT_MAGIC)
    out.extend(struct.pack(">BI", TDLT_VERSION, tgt_len))
    out.extend(hashlib.sha256(target).digest())

    lit_start = 0
    pos = 0
    end_limit = tgt_len - block
    while pos <= end_limit:
        candidates = table.get(target[pos:pos + block])
        if candidates is None:
            pos += 1
            continue
        best_exact = 0
        best_src = -1
        for cand in candidates:
            m_len = _match_forward(source, cand + block, target, pos + block) + block
            if m_len > best_exact:
                best_exact = m_len
                best_src = cand
        if best_exact < block:
            pos += 1
            continue

        # Fuzzy extension across shifted DEX IDs / minor differences.
        fwd_len, fwd_mis = _extend_fuzzy_forward(
            source, best_src + best_exact, target, pos + best_exact, slack=slack
        )
        back_len, back_mis = _extend_fuzzy_backward(
            source, best_src, target, pos, lit_start, slack=slack
        )
        match_t = pos - back_len
        match_s = best_src - back_len
        total_len = back_len + best_exact + fwd_len
        total_mis = back_mis + fwd_mis

        if match_t > lit_start:
            lit = target[lit_start:match_t]
            out.append(TDLT_INSERT)
            out.extend(struct.pack(">I", len(lit)))
            out.extend(lit)
        if total_mis == 0:
            out.append(TDLT_COPY)
            out.extend(struct.pack(">II", match_s, total_len))
        else:
            t_slice = target[match_t:match_t + total_len]
            s_slice = source[match_s:match_s + total_len]
            diff = bytes((a - b) & 0xFF for a, b in zip(t_slice, s_slice))
            out.append(TDLT_ADD)
            out.extend(struct.pack(">II", match_s, total_len))
            out.extend(diff)
        pos = match_t + total_len
        lit_start = pos

    if lit_start < tgt_len:
        lit = target[lit_start:tgt_len]
        out.append(TDLT_INSERT)
        out.extend(struct.pack(">I", len(lit)))
        out.extend(lit)
    out.append(TDLT_END)
    return bytes(out)


def apply_tdlt(source: bytes, delta: bytes) -> bytes:
    """Decode and SHA-256 verify a TDLT v1/v2 binary delta."""
    if len(delta) < 41 or delta[:4] != TDLT_MAGIC:
        raise ValueError("Invalid TDLT magic")
    version, target_size = struct.unpack_from(">BI", delta, 4)
    if version not in (1, 2):
        raise ValueError(f"Unsupported TDLT version: {version}")
    expected_sha = delta[9:41]
    pos = 41
    out = bytearray()
    while True:
        if pos >= len(delta):
            raise ValueError("Truncated TDLT stream")
        opcode = delta[pos]
        pos += 1
        if opcode == TDLT_END:
            break
        if opcode == TDLT_COPY:
            if pos + 8 > len(delta):
                raise ValueError("Truncated TDLT COPY")
            src_off, length = struct.unpack_from(">II", delta, pos)
            pos += 8
            if src_off + length > len(source) or len(out) + length > target_size:
                raise ValueError("TDLT COPY out of bounds")
            out.extend(source[src_off:src_off + length])
        elif opcode == TDLT_INSERT:
            if pos + 4 > len(delta):
                raise ValueError("Truncated TDLT INSERT length")
            length = struct.unpack_from(">I", delta, pos)[0]
            pos += 4
            if pos + length > len(delta) or len(out) + length > target_size:
                raise ValueError("TDLT INSERT out of bounds")
            out.extend(delta[pos:pos + length])
            pos += length
        elif opcode == TDLT_ADD:
            if pos + 8 > len(delta):
                raise ValueError("Truncated TDLT ADD")
            src_off, length = struct.unpack_from(">II", delta, pos)
            pos += 8
            if src_off + length > len(source) or pos + length > len(delta) or len(out) + length > target_size:
                raise ValueError("TDLT ADD out of bounds")
            s_slice = source[src_off:src_off + length]
            d_slice = delta[pos:pos + length]
            out.extend((s + d) & 0xFF for s, d in zip(s_slice, d_slice))
            pos += length
        else:
            raise ValueError(f"Unknown TDLT opcode: {opcode}")
    if len(out) != target_size:
        raise ValueError(f"TDLT size mismatch: got {len(out)}, expected {target_size}")
    result = bytes(out)
    if hashlib.sha256(result).digest() != expected_sha:
        raise ValueError("TDLT SHA-256 verification failed")
    return result


def assemble_dexes(args, decoded, out_dir):
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, source_dir in DEX_DIRS.items():
        subprocess.run([
            args.java, "-cp", args.patcher, "com.android.tools.smali.smali.Main", "assemble",
            "-o", out_dir / name, decoded / source_dir,
        ], check=True)


def read_looks_library():
    loader = (ROOT / "smali_patches/TomteProPatcherLoader.smali").read_text(encoding="utf-8")
    payload = re.search(r'SO_BASE64:Ljava/lang/String; = "([^"]+)"', loader)
    size = re.search(r"EXPECTED_SIZE:I = (0x[0-9a-f]+)", loader)
    if payload is None or size is None:
        raise ValueError("Missing embedded 1.1.5 Looks library")
    library = b64decode(payload[1], validate=True)
    if len(library) != int(size[1], 16) or not library.startswith(b"\x7fELF"):
        raise ValueError("Invalid embedded Looks library")
    return library


def build_signed_eng_apk(args, stock_merged, res_eng_apk, dex_dir, output_apk, looks_library):
    sys.path.insert(0, str(ROOT))
    import build_and_patch_pixelcamera as camera

    camera.ensure_keystore()
    keystore = ROOT / "keystore/debug.keystore"
    if output_apk.exists():
        output_apk.unlink()
    with tempfile.TemporaryDirectory(prefix="camera-113-eng-", dir=output_apk.parent) as tmp:
        tmp_dir = Path(tmp)
        unaligned = tmp_dir / "unaligned.apk"
        aligned = tmp_dir / "aligned.apk"

        replacements = {LOOKS_LIBRARY: looks_library}
        res_compress = {}
        with ZipFile(res_eng_apk) as res_zip:
            for info in res_zip.infolist():
                name = info.filename
                if name in ("AndroidManifest.xml", "resources.arsc") or name.startswith("res/"):
                    replacements[name] = res_zip.read(name)
                    res_compress[name] = info.compress_type
        for dex_name in DEX_DIRS:
            replacements[dex_name] = (dex_dir / dex_name).read_bytes()
            res_compress[dex_name] = ZIP_STORED

        # Python stdlib zipfile defaults ZIP64_LIMIT to 2 GiB (0x7fffffff), which writes
        # ZIP64 extra fields that Android zipalign rejects on 2-4 GiB APKs.
        import zipfile as _zipfile
        prev_limit = _zipfile.ZIP64_LIMIT
        _zipfile.ZIP64_LIMIT = (1 << 32) - 1
        try:
            with ZipFile(stock_merged, "r") as src, ZipFile(unaligned, "w", allowZip64=False) as dst:
                for info in src.infolist():
                    name = info.filename
                    if name.startswith("META-INF/") or name.startswith("res/") or name in replacements:
                        continue
                    new_info = ZipInfo(name, info.date_time)
                    new_info.compress_type = info.compress_type
                    new_info.external_attr = info.external_attr
                    with src.open(info, "r") as stream:
                        dst.writestr(new_info, stream.read(), compress_type=info.compress_type)
                for name, payload in replacements.items():
                    new_info = ZipInfo(name)
                    comp_type = res_compress.get(name, ZIP_DEFLATED)
                    if name == "resources.arsc" or name.endswith((".dex", ".so")):
                        comp_type = ZIP_STORED
                    new_info.compress_type = comp_type
                    dst.writestr(new_info, payload, compress_type=comp_type)
        finally:
            _zipfile.ZIP64_LIMIT = prev_limit

        subprocess.run([find_sdk_tool("zipalign"), "-f", "-P", "16", "4", str(unaligned), str(aligned)], check=True)
        unaligned.unlink(missing_ok=True)
        if output_apk.exists():
            output_apk.unlink()
        subprocess.run([
            find_sdk_tool("apksigner"), "sign",
            "--ks", str(keystore),
            "--ks-pass", "pass:android",
            "--key-pass", "pass:android",
            "--v1-signing-enabled", "true",
            "--v2-signing-enabled", "true",
            "--v3-signing-enabled", "true",
            # Avoid startup timeouts while ART reads DEX from an incremental install.
            "--v4-signing-enabled", "false",
            "--out", str(output_apk),
            str(aligned),
        ], check=True)
        output_apk.with_suffix(output_apk.suffix + ".idsig").unlink(missing_ok=True)
        aligned.unlink(missing_ok=True)


def build(args):
    with ZipFile(args.stock_merged) as stock:
        for model in (
            PORTRAIT_SEGMENTER, PORTRAIT_DEPTH_MODEL, PORTRAIT_DEPTH_POSTPROCESSOR,
            PORTRAIT_MATTING_MODEL, PORTRAIT_HAIR_MODEL,
        ):
            if stock.getinfo(f"assets/{model}").compress_type != ZIP_STORED:
                raise ValueError(f"Portrait model must be uncompressed for AssetManager.openFd: {model}")
    looks_library = read_looks_library()
    with tempfile.TemporaryDirectory(prefix="camera-113-", dir=args.output.parent) as temporary:
        temp = Path(temporary).resolve()

        # 1. Decode and patch resources + compile binary manifests for .morphe and Eng.
        res_base = temp / "res_base"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-s", "--no-assets",
            "-o", res_base, args.stock_base,
        ], check=True)
        patch_resources(res_base)
        stock_manifest = (res_base / "AndroidManifest.xml").read_text(encoding="utf-8")

        patch_manifest_for_package(res_base / "AndroidManifest.xml", MORPHE_PACKAGE)
        res_morphe_apk = temp / "res-morphe.apk"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "b", "-f",
            "-o", res_morphe_apk, res_base,
        ], check=True)

        res_eng_apk = None
        if args.signed_apk is not None:
            (res_base / "AndroidManifest.xml").write_text(stock_manifest, encoding="utf-8")
            patch_manifest_for_package(res_base / "AndroidManifest.xml", ENG_PACKAGE)
            res_eng_apk = temp / "res-eng.apk"
            subprocess.run([
                args.java, "-jar", ROOT / "tools/apktool.jar", "b", "-f",
                "-o", res_eng_apk, res_base,
            ], check=True)

        # 2. Decode stock dexes in raw mode and assemble .morphe dex payload.
        decoded = temp / "decoded"
        subprocess.run([
            args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-r", "--no-assets",
            "-o", decoded, args.stock_base,
        ], check=True)
        patch_smali(decoded, MORPHE_PACKAGE, fast_night_sight=args.fast_night_sight_experiment)
        morphe_dex = temp / "dex-morphe"
        assemble_dexes(args, decoded, morphe_dex)

        dex_checksums = []
        stock_entries = {}
        with ZipFile(args.stock_base) as stock:
            stock_names = set(stock.namelist())
            for name in DEX_DIRS:
                data = stock.read(name)
                stock_entries[name] = data
                dex_checksums.append(f"{name}\t{hashlib.sha256(data).hexdigest()}\n")

        # 3. Compile Camera113Patch.kt -> dex (zero runtime arsclib calls) and pack .mpp.
        patch_jar = temp / "patch.jar"
        subprocess.run([
            args.java, "-cp", str(args.kotlin_lib / "*"), "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler",
            "-jvm-target", "17", "-language-version", "2.2", "-no-stdlib", "-no-reflect",
            "-Xskip-metadata-version-check",
            "-classpath", args.patcher, "-d", patch_jar, HERE / "Camera113Patch.kt",
        ], check=True)
        android_patch = temp / "android"
        android_patch.mkdir()
        d8_cmd = (["cmd", "/c", str(args.d8)] if str(args.d8).lower().endswith(".bat") else [str(args.d8)])
        subprocess.run(d8_cmd + [
            "--min-api", "31", "--lib", str(args.android_jar),
            "--classpath", str(args.patcher), "--output", str(android_patch), str(patch_jar),
        ], check=True)

        # Diff resources against stock base.apk by path and SHA-256.
        # resources.arsc MUST stay inside resources.zip because Morphe merges split modules
        # before running patches, altering the runtime resources.arsc SHA-256.
        resources_zip_path = temp / "resources.zip"
        uncompressed_resources = []
        morphe_res_names = set()
        res_copy_map = []
        diffed_res_count = 0
        kept_res_count = 0
        copied_res_count = 0
        with ZipFile(args.stock_base, "r") as stock, ZipFile(res_morphe_apk, "r") as res_zip, ZipFile(resources_zip_path, "w", compression=ZIP_DEFLATED, compresslevel=9) as rzip:
            # Exclude case-colliding stock res/ paths (e.g. res/T8.xml vs res/t8.xml) from
            # res-copy-map.txt so case-insensitive Windows/macOS filesystems never miss or alias them.
            stock_lower_counts = {}
            for sname in stock_names:
                if sname.startswith("res/"):
                    low = sname.lower()
                    stock_lower_counts[low] = stock_lower_counts.get(low, 0) + 1
            stock_res_by_sha = {}
            for sname in sorted(stock_names):
                if sname.startswith("res/") and stock_lower_counts.get(sname.lower(), 0) == 1:
                    stock_res_by_sha.setdefault(hashlib.sha256(stock.read(sname)).digest(), sname)
            for info in res_zip.infolist():
                name = info.filename
                if name == "resources.arsc":
                    rzip.writestr(name, res_zip.read(name))
                    if info.compress_type == ZIP_STORED:
                        uncompressed_resources.append(name)
                    diffed_res_count += 1
                    continue
                if name == "AndroidManifest.xml" or name.startswith("res/"):
                    morphe_res_names.add(name)
                    if info.compress_type == ZIP_STORED:
                        uncompressed_resources.append(name)
                    payload = res_zip.read(name)
                    if name in stock_names and stock.read(name) == payload:
                        kept_res_count += 1
                        continue
                    if name.startswith("res/"):
                        src_match = stock_res_by_sha.get(hashlib.sha256(payload).digest())
                        if src_match is not None:
                            res_copy_map.append(f"{name}\t{src_match}\n")
                            copied_res_count += 1
                            continue
                    rzip.writestr(name, payload)
                    diffed_res_count += 1
        deleted_resources = sorted(
            name for name in stock_names
            if name.startswith("res/") and name not in morphe_res_names
        )

        # Build and self-verify TDLT v2 binary deltas for classes*.dex only.
        delta_targets = [(name, (morphe_dex / name).read_bytes()) for name in DEX_DIRS]
        delta_manifest = []
        delta_blobs = {}
        print(
            f"[*] Resources diff: {diffed_res_count} changed/new, "
            f"{kept_res_count} same-path unchanged, {copied_res_count} sha-matched copy-map, "
            f"{len(deleted_resources)} deleted"
        )
        for target_name, target_bytes in delta_targets:
            if target_name in stock_entries:
                source_name = target_name
            else:
                source_name = "classes2.dex"
            delta_name = f"{target_name}.tdlt"
            delta_bytes = make_tdlt(stock_entries[source_name], target_bytes)
            decoded_bytes = apply_tdlt(stock_entries[source_name], delta_bytes)
            if decoded_bytes != target_bytes:
                raise ValueError(f"TDLT round-trip mismatch for {target_name}")
            delta_blobs[delta_name] = delta_bytes
            delta_manifest.append(f"{target_name}\t{source_name}\t{delta_name}\n")
            print(f"[*] TDLT {delta_name}: src={source_name} target={len(target_bytes):,}B delta={len(delta_bytes):,}B")

        bundle_path = temp / args.output.name
        with ZipFile(bundle_path, "w", compression=ZIP_DEFLATED, compresslevel=9) as bundle:
            bundle.writestr("META-INF/MANIFEST.MF", "\r\n".join([
                "Manifest-Version: 1.0", "Name: Pixel Camera", f"Version: {PATCH_VERSION}",
                "Source: https://github.com/Numerok/Pixel-Camera", "Author: Akshay Kadam / Numerok",
                "License: GPLv3", "Patcher-Version: 1.8.0", "", "",
            ]))
            with ZipFile(patch_jar) as code:
                for entry in code.infolist():
                    if not entry.is_dir() and entry.filename != "META-INF/MANIFEST.MF":
                        bundle.writestr(entry.filename, code.read(entry))
            bundle.write(android_patch / "classes.dex", "classes.dex")
            bundle.writestr(PAYLOAD + "stock-dex-sha256.txt", "".join(dex_checksums))
            bundle.writestr(PAYLOAD + "deltas.txt", "".join(delta_manifest))
            bundle.writestr(PAYLOAD + "deleted-resources.txt", "".join(f"{name}\n" for name in deleted_resources))
            bundle.writestr(PAYLOAD + "res-copy-map.txt", "".join(res_copy_map))
            bundle.writestr(PAYLOAD + "uncompressed-resources.txt", "".join(f"{name}\n" for name in uncompressed_resources))
            bundle.write(resources_zip_path, PAYLOAD + "resources.zip")
            bundle.writestr(PAYLOAD + LOOKS_LIBRARY, looks_library)
            for delta_name, delta_bytes in delta_blobs.items():
                bundle.writestr(PAYLOAD + delta_name, delta_bytes)
        bundle_path.replace(args.output)

        # 4. Assemble and sign the standalone GoogleCameraEng APK if requested.
        if args.signed_apk is not None:
            decoded_eng = temp / "decoded_eng"
            subprocess.run([
                args.java, "-jar", ROOT / "tools/apktool.jar", "d", "-r", "--no-assets",
                "-o", decoded_eng, args.stock_base,
            ], check=True)
            patch_smali(decoded_eng, ENG_PACKAGE, fast_night_sight=args.fast_night_sight_experiment)
            eng_dex = temp / "dex-eng"
            assemble_dexes(args, decoded_eng, eng_dex)
            build_signed_eng_apk(args, args.stock_merged, res_eng_apk, eng_dex, args.signed_apk, looks_library)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("stock-base", "stock-merged", "java", "kotlin-lib", "patcher", "d8", "android-jar", "output"):
        parser.add_argument(f"--{name}", required=True, type=lambda value: Path(value).resolve())
    parser.add_argument("--signed-apk", required=False, type=lambda value: Path(value).resolve(), default=None)
    parser.add_argument("--fast-night-sight-experiment", action="store_true",
                        help="Include the ADB-controlled handheld 1x Night Sight experiment on Pixel 8 Pro")
    args = parser.parse_args()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    if args.signed_apk is not None:
        args.signed_apk.parent.mkdir(parents=True, exist_ok=True)
    build(args)


if __name__ == "__main__":
    main()
