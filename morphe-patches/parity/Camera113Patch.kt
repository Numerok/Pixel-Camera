package app.morphe.patches.pixelcamera.parity

import app.morphe.patcher.patch.ApkFileType
import app.morphe.patcher.patch.AppTarget
import app.morphe.patcher.patch.Compatibility
import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.ResourcePatchContext
import app.morphe.patcher.patch.rawResourcePatch
import com.reandroid.json.JSONArray
import com.reandroid.json.JSONObject
import java.io.DataInputStream
import java.io.File
import java.io.InputStream
import java.security.MessageDigest
import java.util.zip.ZipInputStream

private const val stockPackage = "com.google.android.GoogleCamera"
private const val stockVersion = "11.3.038.1025013078.20"
private const val looksLibrary = "lib/arm64-v8a/libpropatcher.so"
private const val enabledPatchesAsset = "assets/tomte_patches.txt"

private val pixelCameraCompatibility = Compatibility(
    packageName = stockPackage,
    name = "Pixel Camera",
    description = "Google Pixel Camera 11.3 with modular feature toggles",
    apkFileType = ApkFileType.APKM_REQUIRED,
    appIconColor = 0x4285F4,
    targets = listOf(
        AppTarget(
            version = stockVersion,
            isExperimental = false,
            minSdk = 31,
            description = "Full official Pixel Camera 11.3 APKM",
        )
    ),
)

private fun resource(path: String): InputStream =
    object {}.javaClass.classLoader.getResourceAsStream("camera-11.3/$path")
        ?: throw PatchException("Missing Camera 11.3 patch resource $path")

private fun resourceOrNull(path: String): InputStream? =
    object {}.javaClass.classLoader.getResourceAsStream("camera-11.3/$path")

private fun applyDelta(source: ByteArray, deltaStream: InputStream): ByteArray {
    DataInputStream(deltaStream.buffered()).use { dis ->
        val m0 = dis.readUnsignedByte()
        val m1 = dis.readUnsignedByte()
        val m2 = dis.readUnsignedByte()
        val m3 = dis.readUnsignedByte()
        if (m0 != 'T'.code || m1 != 'D'.code || m2 != 'L'.code || m3 != 'T'.code) {
            throw PatchException("Invalid TDLT magic header")
        }
        val version = dis.readUnsignedByte()
        if (version != 1 && version != 2) {
            throw PatchException("Unsupported TDLT version $version")
        }
        val targetSize = dis.readInt()
        if (targetSize < 0) {
            throw PatchException("Invalid TDLT target size $targetSize")
        }
        val expectedSha = ByteArray(32)
        dis.readFully(expectedSha)

        val out = ByteArray(targetSize)
        val chunk = ByteArray(65536)
        var pos = 0
        while (true) {
            val opcode = dis.readUnsignedByte()
            if (opcode == 0x00) {
                break
            } else if (opcode == 0x01) {
                val srcOff = dis.readInt()
                val len = dis.readInt()
                if (srcOff < 0 || len < 0 || srcOff > source.size - len || pos > targetSize - len) {
                    throw PatchException("TDLT COPY out of bounds (srcOff=$srcOff, len=$len, pos=$pos, src=${source.size}, dst=$targetSize)")
                }
                System.arraycopy(source, srcOff, out, pos, len)
                pos += len
            } else if (opcode == 0x02) {
                val len = dis.readInt()
                if (len < 0 || pos > targetSize - len) {
                    throw PatchException("TDLT INSERT out of bounds (len=$len, pos=$pos, dst=$targetSize)")
                }
                dis.readFully(out, pos, len)
                pos += len
            } else if (opcode == 0x03) {
                val srcOff = dis.readInt()
                val len = dis.readInt()
                if (srcOff < 0 || len < 0 || srcOff > source.size - len || pos > targetSize - len) {
                    throw PatchException("TDLT ADD out of bounds (srcOff=$srcOff, len=$len, pos=$pos, src=${source.size}, dst=$targetSize)")
                }
                var remaining = len
                var sIdx = srcOff
                while (remaining > 0) {
                    val toRead = if (remaining < chunk.size) remaining else chunk.size
                    dis.readFully(chunk, 0, toRead)
                    for (i in 0 until toRead) {
                        out[pos + i] = ((source[sIdx + i].toInt() + chunk[i].toInt()) and 0xFF).toByte()
                    }
                    sIdx += toRead
                    pos += toRead
                    remaining -= toRead
                }
            } else {
                throw PatchException("Unknown TDLT opcode $opcode")
            }
        }
        if (pos != targetSize) {
            throw PatchException("TDLT size mismatch (got $pos, expected $targetSize)")
        }
        val actualSha = MessageDigest.getInstance("SHA-256").digest(out)
        if (!actualSha.contentEquals(expectedSha)) {
            throw PatchException("TDLT SHA-256 mismatch")
        }
        return out
    }
}

private fun digest(file: File): String {
    val sha = MessageDigest.getInstance("SHA-256")
    file.inputStream().use { input ->
        val buffer = ByteArray(65536)
        while (true) {
            val count = input.read(buffer)
            if (count < 0) break
            sha.update(buffer, 0, count)
        }
    }
    return sha.digest().joinToString("") { "%02x".format(it.toInt() and 255) }
}

private fun unpackResourcesZip(apkRoot: File) {
    val canonicalRoot = apkRoot.canonicalPath + File.separator
    val copyMap = ArrayList<Pair<File, String>>()
    val stockCache = HashMap<String, ByteArray>()
    resourceOrNull("res-copy-map.txt")?.use { stream ->
        stream.bufferedReader().useLines { lines ->
            lines.map { it.trim() }.filter { it.isNotEmpty() }.forEach { line ->
                val parts = line.split('\t')
                if (parts.size != 2) {
                    throw PatchException("Invalid res-copy-map.txt line: $line")
                }
                val target = apkRoot.resolve(parts[0])
                val stock = apkRoot.resolve(parts[1])
                if (!target.canonicalPath.startsWith(canonicalRoot) || !stock.canonicalPath.startsWith(canonicalRoot)) {
                    throw PatchException("Unsafe res-copy-map path: $line")
                }
                if (parts[1] !in stockCache) {
                    if (!stock.isFile) {
                        throw PatchException("Missing stock resource for res-copy-map: ${parts[1]}")
                    }
                    stockCache[parts[1]] = stock.readBytes()
                }
                copyMap.add(target to parts[1])
            }
        }
    }
    resourceOrNull("deleted-resources.txt")?.use { stream ->
        stream.bufferedReader().useLines { lines ->
            lines.map { it.trim() }.filter { it.isNotEmpty() }.forEach { relPath ->
                val target = apkRoot.resolve(relPath)
                if (!target.canonicalPath.startsWith(canonicalRoot)) {
                    throw PatchException("Unsafe deleted resource path $relPath")
                }
                if (target.isFile) {
                    target.delete()
                }
            }
        }
    }
    for ((target, stockPath) in copyMap) {
        target.parentFile?.mkdirs()
        target.writeBytes(stockCache[stockPath]!!)
    }
    resource("resources.zip").use { stream ->
        ZipInputStream(stream).use { zip ->
            while (true) {
                val entry = zip.nextEntry ?: break
                if (entry.isDirectory) continue
                val target = apkRoot.resolve(entry.name)
                if (!target.canonicalPath.startsWith(canonicalRoot)) {
                    throw PatchException("Unsafe resource path ${entry.name}")
                }
                target.parentFile?.mkdirs()
                target.outputStream().use { output -> zip.copyTo(output) }
            }
        }
    }
}

private fun updateUncompressedFiles(workspace: File) {
    val target = workspace.resolve("uncompressed-files.json")
    val json = if (target.isFile) JSONObject(target.readText()) else JSONObject()
    val kept = LinkedHashSet<String>()
    json.optJSONArray("paths")?.let { existing ->
        for (index in 0 until existing.length()) {
            val path = existing.getString(index)
            if (!path.startsWith("res/")) {
                kept.add(path)
            }
        }
    }
    resource("uncompressed-resources.txt").bufferedReader().useLines { lines ->
        lines.filter { it.isNotEmpty() }.forEach { kept.add(it) }
    }
    val pathsArray = JSONArray()
    kept.forEach { pathsArray.put(it) }
    json.put("paths", pathsArray)
    target.writeText(json.toString())
}

private fun ResourcePatchContext.enableFeature(key: String) {
    val apkRoot = get("pinlist.meta").parentFile
    val configFile = apkRoot.resolve(enabledPatchesAsset)
    configFile.parentFile?.mkdirs()
    configFile.appendText("$key\n")
}

private val pixelCamera113CorePatch = rawResourcePatch(
    description = "Installs the shared Pixel Camera 11.3 compatibility layer, localized resources, and runtime patch loader.",
) {
    compatibleWith(pixelCameraCompatibility)
    execute {
        val entries = listApkEntries().toSet()
        // Keep the input's stock, device-specific models. The patch only
        // requires the camera library and the Portrait models it selects.
        val required = listOf(
            "lib/arm64-v8a/libgcastartup.so",
            "assets/1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed",
            "assets/midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed",
            "assets/portrait_matting_mask_1024_768.tflite.uncompressed",
            "assets/matting_v2_768.f16.tflite.uncompressed",
        )
        val missing = required.firstOrNull { it !in entries }
        if (missing != null) throw PatchException("Missing $missing. Select the complete Pixel Camera 11.3 APKM.")
        resource("stock-dex-sha256.txt").bufferedReader().use { it.readLines() }
            .map { it.trim() }.filter { it.isNotEmpty() }
            .forEach { line ->
                val (name, sha) = line.split('\t')
                val file = get(name)
                if (digest(file) != sha) throw PatchException("Unexpected $name. Select the supported Pixel Camera 11.3 APKM.")
            }
        val workspace = get("AndroidManifest.xml").parentFile
        val apkRoot = get("pinlist.meta").parentFile
        val deltaLines = resource("deltas.txt").bufferedReader().use { reader ->
            reader.readLines().map { it.trim() }.filter { it.isNotEmpty() }
        }
        val deltas = deltaLines.map { line ->
            val parts = line.split('\t')
            if (parts.size != 3) throw PatchException("Invalid deltas.txt line: $line")
            Triple(parts[0], parts[1], parts[2])
        }
        val sourceCache = HashMap<String, ByteArray>()
        for ((_, sourceEntry, _) in deltas) {
            if (sourceEntry !in sourceCache) {
                val srcFile = if (sourceEntry in entries) get(sourceEntry) else apkRoot.resolve(sourceEntry)
                if (!srcFile.isFile) throw PatchException("Missing delta source $sourceEntry")
                sourceCache[sourceEntry] = srcFile.readBytes()
            }
        }
        for ((targetEntry, sourceEntry, deltaName) in deltas) {
            val sourceBytes = sourceCache[sourceEntry]!!
            val patchedBytes = resource(deltaName).use { stream -> applyDelta(sourceBytes, stream) }
            val targetFile = if (targetEntry in entries) get(targetEntry) else apkRoot.resolve(targetEntry)
            targetFile.parentFile?.mkdirs()
            targetFile.writeBytes(patchedBytes)
        }
        unpackResourcesZip(apkRoot)
        updateUncompressedFiles(workspace)
        val library = apkRoot.resolve(looksLibrary)
        library.parentFile.mkdirs()
        resource(looksLibrary).use { input -> library.outputStream().use { input.copyTo(it) } }
        val configFile = apkRoot.resolve(enabledPatchesAsset)
        configFile.parentFile?.mkdirs()
        configFile.writeText("")
    }
}

private fun featureTogglePatch(
    name: String,
    description: String,
    featureKey: String,
    default: Boolean = true,
) = rawResourcePatch(
    name = name,
    description = description,
    default = default,
) {
    compatibleWith(pixelCameraCompatibility)
    dependsOn(pixelCamera113CorePatch)
    execute {
        enableFeature(featureKey)
    }
}

@Suppress("unused")
val selfieVideoMirrorPatch = featureTogglePatch(
    name = "Add option to save selfie videos as previewed",
    description = "Adds a toggle in Advanced video settings to mirror saved front-camera videos as previewed (EGL surface relay on Pixel 6-10 + native HAL fast-path on Pixel 11+).",
    featureKey = "selfie_video_mirror",
)

@Suppress("unused")
val cameraLooksPatch = featureTogglePatch(
    name = "Unlock Camera Looks and custom 3D LUTs",
    description = "Enables Camera Looks, look restoration, and custom .cube 3D LUT management with intensity controls.",
    featureKey = "camera_looks",
)

@Suppress("unused")
val proControlsPatch = featureTogglePatch(
    name = "Unlock Pro manual controls",
    description = "Unlocks manual focus, shutter speed, ISO, lens selector, and macro focus controls.",
    featureKey = "pro_controls",
)

@Suppress("unused")
val quickAccessPatch = featureTogglePatch(
    name = "Enable Quick Access and dual exposure sliders",
    description = "Enables customizable Quick Access viewfinder controls and paired brightness/shadow sliders.",
    featureKey = "quick_access",
)

@Suppress("unused")
val creatorSuitePatch = featureTogglePatch(
    name = "Unlock Creator Suite",
    description = "Unlocks Creator Suite camera modes and auto-scroll discovery features.",
    featureKey = "creator_suite",
)

@Suppress("unused")
val videoHdrPatch = featureTogglePatch(
    name = "Add 10-bit HDR video quick toggle",
    description = "Adds a 10-bit HDR toggle directly in the video quick settings menu.",
    featureKey = "video_hdr",
)

@Suppress("unused")
val videoAv1Patch = featureTogglePatch(
    name = "Unlock AV1 video encoding",
    description = "Unlocks the AV1 hardware video encoder option in Video settings.",
    featureKey = "video_av1",
)

@Suppress("unused")
val videoSmoothZoomPatch = featureTogglePatch(
    name = "Enable smooth video zoom",
    description = "Applies smooth logarithmic video zoom curves and tuned animation duration.",
    featureKey = "video_smooth_zoom",
)

@Suppress("unused")
val videoTuningPatch = featureTogglePatch(
    name = "Add video quality, sharpness and stabilization options",
    description = "Adds video bitrate/quality, sharpness, noise reduction, and stabilization controls in Advanced video settings.",
    featureKey = "video_tuning",
)

@Suppress("unused")
val photoQualityPatch = featureTogglePatch(
    name = "Add photo quality, sharpness and noise reduction options",
    description = "Adds JPEG quality, photo noise reduction, and photo sharpness controls in Advanced photo settings.",
    featureKey = "photo_quality",
)

@Suppress("unused")
val zoom10xPatch = featureTogglePatch(
    name = "Add 10x quick zoom and 1x focal length cycling",
    description = "Adds a 10x quick zoom stop on telephoto devices and an option to cycle 24/28/35mm focal lengths at 1x.",
    featureKey = "zoom_10x",
)

@Suppress("unused")
val rawOptionsPatch = featureTogglePatch(
    name = "Add uncompressed RAW and separate RAW folder options",
    description = "Unlocks RAW capture controls plus options for uncompressed DNG files and saving RAW photos in Pictures/Raw.",
    featureKey = "raw_options",
)

@Suppress("unused")
val maxBrightnessPatch = featureTogglePatch(
    name = "Add max display brightness option",
    description = "Adds a toggle to set viewfinder screen brightness to 100%.",
    featureKey = "max_brightness",
)

@Suppress("unused")
val photoViewerPatch = featureTogglePatch(
    name = "Add custom photo viewer option",
    description = "Adds a setting to open photos and videos from the camera thumbnail in a chosen gallery app.",
    featureKey = "photo_viewer",
)

@Suppress("unused")
val photoTimestampPatch = featureTogglePatch(
    name = "Add photo timestamp watermark option",
    description = "Adds configurable photo watermark options for phone model, date, time, look name, and custom signature.",
    featureKey = "photo_timestamp",
)

@Suppress("unused")
val motionPhotoAudioPatch = featureTogglePatch(
    name = "Add iPhone-style audio to Motion Photos",
    description = "Adds a Motion Photo settings toggle to record continuous pre- and post-shutter stereo 48 kHz AAC audio in Motion Photos.",
    featureKey = "motion_photo_audio",
)

@Suppress("unused")
val motionPhotoQualityPatch = featureTogglePatch(
    name = "Add Motion Photo quality options",
    description = "Adds resolution (720p, 1080p, 4K, 12MP) and bitrate (12, 38, 60 Mbps) options in Motion Photo settings.",
    featureKey = "motion_photo_quality",
)

@Suppress("unused")
val motionPhotoLengthPatch = featureTogglePatch(
    name = "Add Motion Photo length options",
    description = "Adds configurable pre-shutter and post-shutter duration options (1.0 s to 3.0 s) in Motion Photo settings.",
    featureKey = "motion_photo_length",
)

@Suppress("unused")
val motionPhotoStabilizationPatch = featureTogglePatch(
    name = "Add Motion Photo stabilization options",
    description = "Adds Camera default (EIS + OIS), Optical only (OIS), and Off stabilization options in Motion Photo settings.",
    featureKey = "motion_photo_stabilization",
)

@Suppress("unused")
val motionPhotoRapidShotsPatch = featureTogglePatch(
    name = "Keep Motion Photos on rapid shots",
    description = "Adds a toggle in Motion Photo settings to keep Motion Photo clips during rapid consecutive shots and short or static scenes.",
    featureKey = "motion_photo_rapid_shots",
)

@Suppress("unused")
val motionPhotoContinuousMetadataPatch = featureTogglePatch(
    name = "Add continuous playback metadata to Motion Photos",
    description = "Injects session ID and exact CLOCK_BOOTTIME clip boundary timestamps into Motion Photo XMP metadata for seamless gallery playback.",
    featureKey = "motion_photo_continuous_metadata",
)

@Suppress("unused")
val disableShutterSoundPatch = featureTogglePatch(
    name = "Allow disabling shutter sound",
    description = "Unlocks the Camera sounds toggle in Settings on Japanese and regional-locked Pixel SKUs so shutter sound can be turned off.",
    featureKey = "disable_shutter_sound",
)

@Suppress("unused")
val removeRawPreviewPatch = featureTogglePatch(
    name = "Add option to remove RAW embedded preview",
    description = "Adds a toggle in Settings to strip the embedded JPEG preview (IFD0) from saved DNG RAW files so gallery apps like Google Photos decode the actual RAW.",
    featureKey = "remove_raw_preview",
)

@Suppress("unused")
val manual3aLocksPatch = featureTogglePatch(
    name = "Add AE / AF / WB lock controls",
    description = "Adds a combined AE / AF / WB Lock card to Quick Access Controls customization (Photo and Video modes), immediate 3A lock dispatch, manual focus slider compatibility, and sync with the native tap+hold yellow lock circle.",
    featureKey = "manual_3a_locks",
)

@Suppress("unused")
val brightnessOffsetModePatch = featureTogglePatch(
    name = "Add brightness exposure offset mode",
    description = "Adds a toggle in Advanced settings so the Brightness slider acts as an adapting exposure offset instead of locking AE.",
    featureKey = "brightness_offset_mode",
)

@Suppress("unused")
val disableFaceBrighteningPatch = featureTogglePatch(
    name = "Add option to disable face brightening",
    description = "Adds a toggle in Advanced settings to turn off automatic HDR+ and Portrait face brightening while keeping face autofocus.",
    featureKey = "disable_face_brightening",
)

@Suppress("unused")
val extraHdrDenoisePatch = featureTogglePatch(
    name = "Add extra HDR+ denoise & artifact reduction option",
    description = "Adds a toggle in Advanced settings to disable extra HDR+ Shasta, Pecan v2, Motion EF, and generative zoom sharpening.",
    featureKey = "extra_hdr_denoise",
)

@Suppress("unused")
val motionPhotoTiltStopPatch = featureTogglePatch(
    name = "Add Motion Photo tilt auto-stop option",
    description = "Adds a toggle in Motion Photo settings to stop post-shutter recording early when tilting the camera downward or moving abruptly.",
    featureKey = "motion_photo_tilt_stop",
)

@Suppress("unused")
val videoAudioSourcePatch = featureTogglePatch(
    name = "Add video audio source option",
    description = "Adds a Video audio source selector (Unprocessed, Camcorder, Mic, Voice) in Advanced video settings.",
    featureKey = "video_audio_source",
)
