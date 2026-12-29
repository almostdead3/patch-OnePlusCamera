package com.oneplus.camera;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;
import com.oneplus.camera.media.ImagePlane;
import java.io.ByteArrayOutputStream;

/** Saves front camera photos mirrored when the camera HAL cannot do it itself. */
public final class MirrorHelper {
    private static final String TAG = "MirrorHelper";

    public static void apply(CaptureHandle handle, int format, ImagePlane[] planes) {
        try {
            if (handle == null || !handle.isMirrored() || format != 256
                    || planes == null || planes.length != 1) {
                return;
            }
            ImagePlane p = planes[0];
            byte[] out = mirror(p.getData());
            if (out != null) {
                planes[0] = new ImagePlane(out, p.getPixelStride(), p.getRowStride());
            }
        } catch (Throwable t) {
            Log.e(TAG, "Cannot mirror photo, keeping the original", t);
        }
    }

    private static byte[] mirror(byte[] jpeg) {
        byte[] exif = findExif(jpeg);
        int orientation = exif == null ? 1 : orientation(exif);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inMutable = true;
        Bitmap bitmap = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length, options);
        if (bitmap == null) {
            return null;
        }
        int w = bitmap.getWidth();
        int h = bitmap.getHeight();
        int[] a = new int[w];
        if (orientation >= 5 && orientation <= 8) {
            // Shown rotated by 90 degrees: left-right on screen is top-bottom in the pixels.
            int[] b = new int[w];
            for (int y = 0; y < h / 2; y++) {
                bitmap.getPixels(a, 0, w, 0, y, w, 1);
                bitmap.getPixels(b, 0, w, 0, h - 1 - y, w, 1);
                bitmap.setPixels(b, 0, w, 0, y, w, 1);
                bitmap.setPixels(a, 0, w, 0, h - 1 - y, w, 1);
            }
        } else {
            for (int y = 0; y < h; y++) {
                bitmap.getPixels(a, 0, w, 0, y, w, 1);
                for (int l = 0, r = w - 1; l < r; l++, r--) {
                    int t = a[l];
                    a[l] = a[r];
                    a[r] = t;
                }
                bitmap.setPixels(a, 0, w, 0, y, w, 1);
            }
        }
        ByteArrayOutputStream stream = new ByteArrayOutputStream(jpeg.length);
        boolean ok = bitmap.compress(Bitmap.CompressFormat.JPEG, 100, stream);
        bitmap.recycle();
        if (!ok) {
            return null;
        }
        byte[] encoded = stream.toByteArray();
        return exif == null ? encoded : insertExif(encoded, exif);
    }

    /** Returns the whole APP1 Exif segment, marker included, or null. */
    static byte[] findExif(byte[] d) {
        int i = 2;
        while (i + 4 <= d.length && (d[i] & 0xff) == 0xff) {
            int marker = d[i + 1] & 0xff;
            if (marker == 0xda) {
                break;
            }
            int size = ((d[i + 2] & 0xff) << 8 | (d[i + 3] & 0xff)) + 2;
            if (i + size > d.length) {
                break;
            }
            if (marker == 0xe1 && size > 18 && d[i + 4] == 'E' && d[i + 5] == 'x'
                    && d[i + 6] == 'i' && d[i + 7] == 'f') {
                byte[] out = new byte[size];
                System.arraycopy(d, i, out, 0, size);
                return out;
            }
            i += size;
        }
        return null;
    }

    private static int read(byte[] d, int at, int count, boolean little) {
        int value = 0;
        for (int i = 0; i < count; i++) {
            value = value << 8 | (d[at + (little ? count - 1 - i : i)] & 0xff);
        }
        return value;
    }

    /** Reads the orientation tag and unlinks the (not mirrored) embedded thumbnail. */
    static int orientation(byte[] e) {
        int result = 1;
        int tiff = 10;
        boolean little = e[tiff] == 'I';
        int ifd = tiff + read(e, tiff + 4, 4, little);
        if (ifd < tiff || ifd + 2 > e.length) {
            return result;
        }
        int count = read(e, ifd, 2, little);
        for (int i = 0; i < count; i++) {
            int entry = ifd + 2 + i * 12;
            if (entry + 12 > e.length) {
                return result;
            }
            if (read(e, entry, 2, little) == 0x0112) {
                result = read(e, entry + 8, 2, little);
            }
        }
        int next = ifd + 2 + count * 12;
        if (next + 4 <= e.length) {
            e[next] = 0;
            e[next + 1] = 0;
            e[next + 2] = 0;
            e[next + 3] = 0;
        }
        return result;
    }

    static byte[] insertExif(byte[] jpeg, byte[] exif) {
        int after = 2;
        // Drop the encoder's own JFIF header so that Exif comes first.
        if (jpeg.length > 6 && (jpeg[2] & 0xff) == 0xff && (jpeg[3] & 0xff) == 0xe0) {
            after = 4 + ((jpeg[4] & 0xff) << 8 | (jpeg[5] & 0xff));
        }
        byte[] out = new byte[2 + exif.length + jpeg.length - after];
        out[0] = jpeg[0];
        out[1] = jpeg[1];
        System.arraycopy(exif, 0, out, 2, exif.length);
        System.arraycopy(jpeg, after, out, 2 + exif.length, jpeg.length - after);
        return out;
    }
}
