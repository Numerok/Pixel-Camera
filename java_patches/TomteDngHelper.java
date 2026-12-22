package com.google.android.patch.cameralooks;

import android.util.Log;
import java.nio.ByteBuffer;

/**
 * Strips the embedded JPEG preview (IFD0) from saved DNG RAW files and promotes
 * the full-resolution Bayer CFA SubIFD0 to IFD0.
 *
 * Uses an EOF-append + non-overlapping preview zero-fill strategy so every
 * existing offset in the DNG (tiles, ExifIFD, ProfileLookTableData,
 * ProfileGainTableMap2, OpcodeList2/3, etc.) remains 100% valid.
 *
 * Zero inner classes. Pure ASCII.
 */
public final class TomteDngHelper {
    private static final String LOG_TAG = "TomteDNG";
    private static final String PATCH_KEY = "remove_raw_preview";
    private static final String PREF_KEY = "pref_remove_raw_preview_key";

    private static final int TIFF_MAGIC = 42;
    private static final int TAG_NEW_SUBFILE_TYPE = 254;
    private static final int TAG_PHOTOMETRIC = 262;
    private static final int TAG_STRIP_OFFSETS = 273;
    private static final int TAG_STRIP_BYTE_COUNTS = 279;
    private static final int TAG_TILE_OFFSETS = 324;
    private static final int TAG_TILE_BYTE_COUNTS = 325;
    private static final int TAG_SUB_IFDS = 330;

    private static final int PHOTOMETRIC_CFA = 32803;
    private static final int PHOTOMETRIC_LINEAR_RAW = 34892;

    private static final int MAX_SUPPORTED_SIZE = 0x40000000;

    private TomteDngHelper() {
    }

    private static boolean getBooleanPref(String key, boolean defaultValue) {
        try {
            Object val = TomteInitHelper.getPrefEntry(key);
            if (val == null) {
                return defaultValue;
            }
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue();
            }
            if (val instanceof CharSequence) {
                String s = val.toString();
                if ("1".equals(s) || "true".equalsIgnoreCase(s)) {
                    return true;
                }
                if ("0".equals(s) || "false".equalsIgnoreCase(s)) {
                    return false;
                }
            } else if (val instanceof Number) {
                return ((Number) val).intValue() != 0;
            }
        } catch (Throwable ignored) {
        }
        return defaultValue;
    }

    private static boolean isRemoveRawPreviewEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_KEY)) {
                return false;
            }
            return getBooleanPref(PREF_KEY, false);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static ByteBuffer stripEmbeddedPreview(ByteBuffer input) {
        if (input == null) {
            return null;
        }
        try {
            if (!isRemoveRawPreviewEnabled()) {
                return input;
            }
            ByteBuffer dup = input.duplicate();
            int len = dup.remaining();
            if (len < 16 || len > MAX_SUPPORTED_SIZE) {
                return input;
            }
            byte[] src = new byte[len];
            dup.get(src);

            boolean le;
            if (src[0] == 'I' && src[1] == 'I') {
                le = true;
            } else if (src[0] == 'M' && src[1] == 'M') {
                le = false;
            } else {
                return input;
            }

            if (readU16(src, 2, le) != TIFF_MAGIC) {
                return input;
            }

            long ifd0OffL = readU32(src, 4, le);
            if (!isValidIfd(src, ifd0OffL, le)) {
                return input;
            }
            int ifd0Off = (int) ifd0OffL;
            int ifd0Count = readU16(src, ifd0Off, le);

            // Verify IFD0 is a reduced-resolution preview (NewSubfileType == 1).
            long ifd0Subfile = findScalarTag(src, ifd0Off, ifd0Count, TAG_NEW_SUBFILE_TYPE, le);
            if (ifd0Subfile != 1L) {
                return input;
            }

            // Locate Bayer CFA SubIFD (NewSubfileType == 0, Photometric == CFA or LinearRaw).
            long[] subIfds = findU32ArrayTag(src, ifd0Off, ifd0Count, TAG_SUB_IFDS, le);
            if (subIfds == null || subIfds.length == 0) {
                return input;
            }
            int bayerOff = -1;
            int bayerCount = 0;
            for (int i = 0; i < subIfds.length; i++) {
                long candOffL = subIfds[i];
                if (!isValidIfd(src, candOffL, le)) {
                    continue;
                }
                int candOff = (int) candOffL;
                int candCount = readU16(src, candOff, le);
                long subType = findScalarTag(src, candOff, candCount, TAG_NEW_SUBFILE_TYPE, le);
                long photo = findScalarTag(src, candOff, candCount, TAG_PHOTOMETRIC, le);
                if (subType == 0L && (photo == PHOTOMETRIC_CFA || photo == PHOTOMETRIC_LINEAR_RAW)) {
                    bayerOff = candOff;
                    bayerCount = candCount;
                    break;
                }
            }
            if (bayerOff < 0) {
                return input;
            }

            // Build merged entry list: kept IFD0 entries + all Bayer SubIFD entries.
            int[] keptTags = new int[ifd0Count + bayerCount];
            int[] keptSrcOff = new int[ifd0Count + bayerCount];
            int mergedCount = 0;

            for (int i = 0; i < ifd0Count; i++) {
                int entryOff = ifd0Off + 2 + i * 12;
                int tag = readU16(src, entryOff, le);
                if (isPreviewLayoutTag(tag)) {
                    continue;
                }
                if (hasTag(src, bayerOff, bayerCount, tag, le)) {
                    continue;
                }
                keptTags[mergedCount] = tag;
                keptSrcOff[mergedCount] = entryOff;
                mergedCount++;
            }

            for (int i = 0; i < bayerCount; i++) {
                int entryOff = bayerOff + 2 + i * 12;
                int tag = readU16(src, entryOff, le);
                keptTags[mergedCount] = tag;
                keptSrcOff[mergedCount] = entryOff;
                mergedCount++;
            }

            if (mergedCount <= 0) {
                return input;
            }

            // Insertion sort ascending by unsigned 16-bit tag ID (no inner classes).
            for (int i = 1; i < mergedCount; i++) {
                int keyTag = keptTags[i];
                int keyOff = keptSrcOff[i];
                int j = i - 1;
                while (j >= 0 && keptTags[j] > keyTag) {
                    keptTags[j + 1] = keptTags[j];
                    keptSrcOff[j + 1] = keptSrcOff[j];
                    j--;
                }
                keptTags[j + 1] = keyTag;
                keptSrcOff[j + 1] = keyOff;
            }

            // Append merged IFD at 2-byte aligned EOF so all existing offsets stay valid.
            int mergedIfdOff = (len + 1) & ~1;
            int mergedIfdSize = 2 + mergedCount * 12 + 4;
            int outLen = mergedIfdOff + mergedIfdSize;
            if (outLen <= len || outLen > MAX_SUPPORTED_SIZE) {
                return input;
            }

            byte[] out = new byte[outLen];
            System.arraycopy(src, 0, out, 0, len);

            writeU16(out, mergedIfdOff, mergedCount, le);
            for (int i = 0; i < mergedCount; i++) {
                System.arraycopy(src, keptSrcOff[i], out, mergedIfdOff + 2 + i * 12, 12);
            }
            writeU32(out, mergedIfdOff + 2 + mergedCount * 12, 0L, le);

            // Point TIFF header to the promoted Bayer IFD0.
            writeU32(out, 4, mergedIfdOff & 0xFFFFFFFFL, le);

            // Zero-fill old IFD0 preview strip/tile ranges when non-overlapping.
            int zeroedBytes = zeroPreviewRanges(
                    src, out, ifd0Off, ifd0Count, bayerOff, bayerCount, keptSrcOff, mergedCount, le);

            Log.i(LOG_TAG, "Stripped DNG preview: zeroed=" + zeroedBytes + "B mergedTags=" + mergedCount);
            return ByteBuffer.wrap(out);
        } catch (Throwable t) {
            Log.w(LOG_TAG, "stripEmbeddedPreview failed, keeping original DNG", t);
            return input;
        }
    }

    private static int zeroPreviewRanges(
            byte[] src,
            byte[] out,
            int ifd0Off,
            int ifd0Count,
            int bayerOff,
            int bayerCount,
            int[] keptSrcOff,
            int mergedCount,
            boolean le) {
        int zeroed = 0;
        long[] pOffs = findU32ArrayTag(src, ifd0Off, ifd0Count, TAG_STRIP_OFFSETS, le);
        long[] pCnts = findU32ArrayTag(src, ifd0Off, ifd0Count, TAG_STRIP_BYTE_COUNTS, le);
        zeroed += zeroPairsIfSafe(src, out, pOffs, pCnts, ifd0Off, ifd0Count, bayerOff, bayerCount, keptSrcOff, mergedCount, le);

        long[] tOffs = findU32ArrayTag(src, ifd0Off, ifd0Count, TAG_TILE_OFFSETS, le);
        long[] tCnts = findU32ArrayTag(src, ifd0Off, ifd0Count, TAG_TILE_BYTE_COUNTS, le);
        zeroed += zeroPairsIfSafe(src, out, tOffs, tCnts, ifd0Off, ifd0Count, bayerOff, bayerCount, keptSrcOff, mergedCount, le);
        return zeroed;
    }

    private static int zeroPairsIfSafe(
            byte[] src,
            byte[] out,
            long[] offs,
            long[] cnts,
            int ifd0Off,
            int ifd0Count,
            int bayerOff,
            int bayerCount,
            int[] keptSrcOff,
            int mergedCount,
            boolean le) {
        if (offs == null || cnts == null || offs.length != cnts.length) {
            return 0;
        }
        long[] bStripOffs = findU32ArrayTag(src, bayerOff, bayerCount, TAG_STRIP_OFFSETS, le);
        long[] bStripCnts = findU32ArrayTag(src, bayerOff, bayerCount, TAG_STRIP_BYTE_COUNTS, le);
        long[] bTileOffs = findU32ArrayTag(src, bayerOff, bayerCount, TAG_TILE_OFFSETS, le);
        long[] bTileCnts = findU32ArrayTag(src, bayerOff, bayerCount, TAG_TILE_BYTE_COUNTS, le);
        long ifd0End = ifd0Off + 2L + ifd0Count * 12L + 4L;
        long bayerEnd = bayerOff + 2L + bayerCount * 12L + 4L;

        int total = 0;
        for (int i = 0; i < offs.length; i++) {
            long start = offs[i];
            long count = cnts[i];
            if (start < 8L || count <= 0L) {
                continue;
            }
            long end = start + count;
            if (end > src.length || end < start) {
                continue;
            }
            if (rangesOverlap(start, end, ifd0Off, ifd0End)) {
                continue;
            }
            if (rangesOverlap(start, end, bayerOff, bayerEnd)) {
                continue;
            }
            if (overlapsPairs(start, end, bStripOffs, bStripCnts)) {
                continue;
            }
            if (overlapsPairs(start, end, bTileOffs, bTileCnts)) {
                continue;
            }
            if (overlapsOutOfLineValues(src, start, end, keptSrcOff, mergedCount, le)) {
                continue;
            }
            int s = (int) start;
            int e = (int) end;
            for (int k = s; k < e; k++) {
                out[k] = 0;
            }
            total += (e - s);
        }
        return total;
    }

    private static boolean overlapsPairs(long start, long end, long[] offs, long[] cnts) {
        if (offs == null || cnts == null || offs.length != cnts.length) {
            return false;
        }
        for (int i = 0; i < offs.length; i++) {
            long o = offs[i];
            long c = cnts[i];
            if (c <= 0L) {
                continue;
            }
            if (rangesOverlap(start, end, o, o + c)) {
                return true;
            }
        }
        return false;
    }

    private static boolean overlapsOutOfLineValues(
            byte[] src, long start, long end, int[] keptSrcOff, int mergedCount, boolean le) {
        for (int i = 0; i < mergedCount; i++) {
            int entryOff = keptSrcOff[i];
            int type = readU16(src, entryOff + 2, le);
            long count = readU32(src, entryOff + 4, le);
            int elemSize = typeSize(type);
            if (elemSize <= 0 || count <= 0L) {
                continue;
            }
            long byteLen = count * elemSize;
            if (byteLen > 4L) {
                long valOff = readU32(src, entryOff + 8, le);
                if (rangesOverlap(start, end, valOff, valOff + byteLen)) {
                    return true;
                }
            }
        }
        return false;
    }

    private static boolean rangesOverlap(long aStart, long aEnd, long bStart, long bEnd) {
        return aStart < bEnd && bStart < aEnd;
    }

    private static boolean isPreviewLayoutTag(int tag) {
        switch (tag) {
            case 254: // NewSubfileType
            case 256: // ImageWidth
            case 257: // ImageLength
            case 258: // BitsPerSample
            case 259: // Compression
            case 262: // PhotometricInterpretation
            case 273: // StripOffsets
            case 277: // SamplesPerPixel
            case 278: // RowsPerStrip
            case 279: // StripByteCounts
            case 284: // PlanarConfiguration
            case 322: // TileWidth
            case 323: // TileLength
            case 324: // TileOffsets
            case 325: // TileByteCounts
            case 330: // SubIFDs
            case 513: // JPEGInterchangeFormat
            case 514: // JPEGInterchangeFormatLength
            case 530: // YCbCrSubSampling
            case 531: // YCbCrPositioning
                return true;
            default:
                return false;
        }
    }

    private static boolean isValidIfd(byte[] src, long offL, boolean le) {
        if (offL < 8L || offL + 6L > src.length) {
            return false;
        }
        int off = (int) offL;
        int count = readU16(src, off, le);
        if (count <= 0 || count > 2048) {
            return false;
        }
        return off + 2L + count * 12L + 4L <= src.length;
    }

    private static boolean hasTag(byte[] src, int ifdOff, int count, int targetTag, boolean le) {
        for (int i = 0; i < count; i++) {
            if (readU16(src, ifdOff + 2 + i * 12, le) == targetTag) {
                return true;
            }
        }
        return false;
    }

    private static long findScalarTag(byte[] src, int ifdOff, int count, int targetTag, boolean le) {
        for (int i = 0; i < count; i++) {
            int entryOff = ifdOff + 2 + i * 12;
            if (readU16(src, entryOff, le) != targetTag) {
                continue;
            }
            int type = readU16(src, entryOff + 2, le);
            long cnt = readU32(src, entryOff + 4, le);
            if (cnt != 1L) {
                return -1L;
            }
            if (type == 3) {
                return readU16(src, entryOff + 8, le);
            }
            if (type == 4 || type == 13) {
                return readU32(src, entryOff + 8, le);
            }
            return -1L;
        }
        return -1L;
    }

    private static long[] findU32ArrayTag(byte[] src, int ifdOff, int count, int targetTag, boolean le) {
        for (int i = 0; i < count; i++) {
            int entryOff = ifdOff + 2 + i * 12;
            if (readU16(src, entryOff, le) != targetTag) {
                continue;
            }
            int type = readU16(src, entryOff + 2, le);
            int elemSize;
            if (type == 3) {
                elemSize = 2;
            } else if (type == 4 || type == 13) {
                elemSize = 4;
            } else {
                return null;
            }
            long cntL = readU32(src, entryOff + 4, le);
            if (cntL <= 0L || cntL > 65536L) {
                return null;
            }
            int cnt = (int) cntL;
            long byteLen = cntL * elemSize;
            int dataOff;
            if (byteLen <= 4L) {
                dataOff = entryOff + 8;
            } else {
                long valOffL = readU32(src, entryOff + 8, le);
                if (valOffL < 8L || valOffL + byteLen > src.length) {
                    return null;
                }
                dataOff = (int) valOffL;
            }
            long[] out = new long[cnt];
            for (int k = 0; k < cnt; k++) {
                int p = dataOff + k * elemSize;
                out[k] = (elemSize == 2) ? readU16(src, p, le) : readU32(src, p, le);
            }
            return out;
        }
        return null;
    }

    private static int typeSize(int type) {
        switch (type) {
            case 1:  // BYTE
            case 2:  // ASCII
            case 6:  // SBYTE
            case 7:  // UNDEFINED
                return 1;
            case 3:  // SHORT
            case 8:  // SSHORT
                return 2;
            case 4:  // LONG
            case 9:  // SLONG
            case 11: // FLOAT
            case 13: // IFD
                return 4;
            case 5:  // RATIONAL
            case 10: // SRATIONAL
            case 12: // DOUBLE
                return 8;
            default:
                return 0;
        }
    }

    private static int readU16(byte[] b, int off, boolean le) {
        if (le) {
            return (b[off] & 0xFF) | ((b[off + 1] & 0xFF) << 8);
        }
        return ((b[off] & 0xFF) << 8) | (b[off + 1] & 0xFF);
    }

    private static long readU32(byte[] b, int off, boolean le) {
        if (le) {
            return (b[off] & 0xFFL)
                    | ((b[off + 1] & 0xFFL) << 8)
                    | ((b[off + 2] & 0xFFL) << 16)
                    | ((b[off + 3] & 0xFFL) << 24);
        }
        return ((b[off] & 0xFFL) << 24)
                | ((b[off + 1] & 0xFFL) << 16)
                | ((b[off + 2] & 0xFFL) << 8)
                | (b[off + 3] & 0xFFL);
    }

    private static void writeU16(byte[] b, int off, int val, boolean le) {
        if (le) {
            b[off] = (byte) (val & 0xFF);
            b[off + 1] = (byte) ((val >>> 8) & 0xFF);
        } else {
            b[off] = (byte) ((val >>> 8) & 0xFF);
            b[off + 1] = (byte) (val & 0xFF);
        }
    }

    private static void writeU32(byte[] b, int off, long val, boolean le) {
        if (le) {
            b[off] = (byte) (val & 0xFFL);
            b[off + 1] = (byte) ((val >>> 8) & 0xFFL);
            b[off + 2] = (byte) ((val >>> 16) & 0xFFL);
            b[off + 3] = (byte) ((val >>> 24) & 0xFFL);
        } else {
            b[off] = (byte) ((val >>> 24) & 0xFFL);
            b[off + 1] = (byte) ((val >>> 16) & 0xFFL);
            b[off + 2] = (byte) ((val >>> 8) & 0xFFL);
            b[off + 3] = (byte) (val & 0xFFL);
        }
    }
}
