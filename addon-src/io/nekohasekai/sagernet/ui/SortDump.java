/*
 * Copyright (c) 2026 weilai090624-code
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

package io.nekohasekai.sagernet.ui;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.net.Uri;
import android.provider.MediaStore;

import java.lang.reflect.Method;
import java.util.List;

/** 把排序链路的实际数据导出到「下载」目录里的 jjbx-sort-dump.txt，用来核对界面与数据是否一致。 */
public final class SortDump {
    private static final String NAME = "jjbx-sort-dump.txt";

    private static Object call(Object target, String name) {
        try {
            Method method = target.getClass().getMethod(name);
            return method.invoke(target);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String text(Object value) {
        return value == null ? "-" : String.valueOf(value);
    }

    private static final StringBuilder LOG = new StringBuilder();

    public static void write(android.content.Context context, String reason, Object adapter, Object incoming, Object outgoing) {
        if (context == null) return;
        try {
            if (LOG.length() > 200000) LOG.setLength(0);
            StringBuilder out = LOG;
            out.append("=== ").append(reason).append(" ===\n");
            out.append("time=").append(System.currentTimeMillis()).append('\n');
            out.append("reason=").append(reason).append('\n');
            out.append("byLatency=").append(NodeSortHelper.byLatency()).append('\n');
            try {
                out.append("prefsByLatency=").append(context.getSharedPreferences("jj_node_sort", android.content.Context.MODE_PRIVATE)
                    .getBoolean("by_latency", false)).append('\n');
            } catch (Throwable error) {
                out.append("prefsByLatency=<error ").append(error).append(">\n");
            }
            out.append("measuredCount=").append(NodeSortHelper.measuredCount()).append('\n');
            out.append("lastStatus=").append(NodeSortHelper.lastStatus()).append('\n');
            out.append("adapter=").append(adapter == null ? "null" : adapter.getClass().getName())
                .append('@').append(adapter == null ? 0 : adapter.hashCode()).append('\n');
            out.append("adapterList=").append(listOf(adapter)).append('\n');
            dump(out, "incoming", incoming);
            dump(out, "outgoing", outgoing);
            dump(out, "adapterNow", listOf(adapter));
            save(context, out.toString());
        } catch (Throwable error) {
            android.util.Log.w("JJSort", "dump failed: " + error);
        }
    }

    private static List<?> listOf(Object adapter) {
        if (adapter == null) return null;
        Object value = call(adapter, "getList");
        return value instanceof List ? (List<?>) value : null;
    }

    private static void dump(StringBuilder out, String title, Object source) {
        List<?> list = source instanceof List ? (List<?>) source : null;
        if (list == null) {
            out.append(title).append("=<null>\n");
            return;
        }
        int alive = 0, statusOne = 0, pingPositive = 0;
        for (Object item : list) {
            Object status = call(item, "getStatus");
            Object ping = call(item, "getPing");
            if (status instanceof Number && ((Number) status).intValue() == 1) statusOne++;
            if (ping instanceof Number && ((Number) ping).intValue() > 0) pingPositive++;
            if (status instanceof Number && ((Number) status).intValue() == 1
                && ping instanceof Number && ((Number) ping).intValue() > 0) alive++;
        }
        out.append(title).append(": size=").append(list.size())
            .append(" status1=").append(statusOne)
            .append(" ping>0=").append(pingPositive)
            .append(" measured=").append(alive).append('\n');
        int limit = Math.min(list.size(), 60);
        for (int index = 0; index < limit; index++) {
            Object item = list.get(index);
            out.append("  #").append(index)
                .append(" id=").append(text(call(item, "getId")))
                .append(" order=").append(text(call(item, "getUserOrder")))
                .append(" status=").append(text(call(item, "getStatus")))
                .append(" ping=").append(text(call(item, "getPing")))
                .append(" name=").append(text(call(item, "getDisplayName")))
                .append('\n');
        }
    }

    private static void save(android.content.Context context, String body) {
        ContentResolver resolver = context.getContentResolver();
        try {
            Uri collection = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
            android.database.Cursor cursor = resolver.query(collection,
                new String[]{MediaStore.MediaColumns._ID, MediaStore.MediaColumns.DISPLAY_NAME},
                null, null, null);
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    String name = cursor.getString(1);
                    if (name != null && name.startsWith("jjbx-sort-dump")) {
                        Uri old = android.content.ContentUris.withAppendedId(collection, cursor.getLong(0));
                        resolver.delete(old, null, null);
                    }
                }
                cursor.close();
            }
            ContentValues values = new ContentValues();
            values.put(MediaStore.MediaColumns.DISPLAY_NAME, NAME);
            values.put(MediaStore.MediaColumns.MIME_TYPE, "text/plain");
            values.put(MediaStore.MediaColumns.RELATIVE_PATH, android.os.Environment.DIRECTORY_DOWNLOADS);
            Uri uri = resolver.insert(collection, values);
            if (uri == null) return;
            try (java.io.OutputStream stream = resolver.openOutputStream(uri, "w")) {
                if (stream == null) return;
                stream.write(body.getBytes("UTF-8"));
                stream.flush();
            }
            android.util.Log.w("JJSort", "dumped to Download/" + NAME);
        } catch (Throwable error) {
            android.util.Log.w("JJSort", "media dump failed: " + error);
        }
    }
}
