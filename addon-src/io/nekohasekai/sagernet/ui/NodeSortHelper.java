package io.nekohasekai.sagernet.ui;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * 节点列表排序：订阅顺序（userOrder）与延迟升序之间切换。
 *
 * 订阅顺序 = 数据库 ORDER BY userOrder，与订阅下发顺序一致；
 * 曾用 id 排序，重新拉订阅后 id 与 userOrder 不一致，会打乱订阅顺序。
 *
 * 延迟顺序 = 已测（status 正常且 ping > 0）在前按 ping 升序，
 * 未测/失败在后；同档位再按 userOrder、id 稳定。
 */
public final class NodeSortHelper {
    private static final String PREFS = "jj_node_sort";
    private static final String KEY = "by_latency";
    private static boolean byLatency = false;
    /** 最近一次排序里已测（ping > 0）的节点数，用来在抽屉上给个直观提示。 */
    private static int measuredCount = 0;
    /** 最近一次排序/切换的结果摘要，直接显示在抽屉那行，方便定位问题。 */
    private static String lastStatus = "-";
    private static boolean initialized = false;

    public static boolean byLatency() { return byLatency; }

    /** 只在首次读盘；之后由 toggle 控制，避免列表刷新时把刚改的状态覆盖回去。 */
    private static void ensureLoaded(android.content.Context context) {
        if (initialized || context == null) return;
        initialized = true;
        load(context);
    }

    private static void load(android.content.Context context) {
        if (context == null) return;
        try {
            byLatency = context.getSharedPreferences(PREFS, android.content.Context.MODE_PRIVATE)
                .getBoolean(KEY, false);
        } catch (Throwable ignored) {
        }
    }

    private static void save(android.content.Context context) {
        if (context == null) return;
        try {
            context.getSharedPreferences(PREFS, android.content.Context.MODE_PRIVATE)
                .edit().putBoolean(KEY, byLatency).apply();
        } catch (Throwable ignored) {
        }
    }

    public static String label() { return byLatency ? "延迟排序" : "订阅顺序"; }

    /** 抽屉行的完整标题，创建时即反映已保存的选择。 */
    public static String title(android.content.Context context) {
        ensureLoaded(context);
        return "节点排序 · " + label();
    }

    private static boolean field(Object target, String name, Object value) {
        Class<?> type = target.getClass();
        while (type != null) {
            try {
                Field found = type.getDeclaredField(name);
                found.setAccessible(true);
                found.set(target, value);
                return true;
            } catch (NoSuchFieldException ignored) {
                type = type.getSuperclass();
            } catch (Throwable ignored) {
                return false;
            }
        }
        return false;
    }

    private static Object field(Object target, String name) {
        Class<?> type = target.getClass();
        while (type != null) {
            try {
                Field found = type.getDeclaredField(name);
                found.setAccessible(true);
                return found.get(target);
            } catch (NoSuchFieldException ignored) {
                type = type.getSuperclass();
            } catch (Throwable ignored) {
                return null;
            }
        }
        return null;
    }

    private static Object invoke(Object target, String name) {
        try {
            return target.getClass().getMethod(name).invoke(target);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static long idOf(Object proxy) {
        Object value = invoke(proxy, "getId");
        if (value instanceof Number) return ((Number) value).longValue();
        return Long.MAX_VALUE;
    }

    /** 订阅内顺序；拿不到时退回 id，保证仍然是确定的全序。 */
    private static long orderOf(Object proxy) {
        Object value = invoke(proxy, "getUserOrder");
        if (value instanceof Number) return ((Number) value).longValue();
        return idOf(proxy);
    }

    private static int pingOf(Object proxy) {
        Object value = invoke(proxy, "getPing");
        if (value instanceof Number) return ((Number) value).intValue();
        return -1;
    }

    private static int statusOf(Object proxy) {
        Object value = invoke(proxy, "getStatus");
        if (value instanceof Number) return ((Number) value).intValue();
        return -1;
    }

    /**
     * 已测 = status == 1、ping > 0、且没有上一次的失败信息。
     *
     * error 字段记录「上一次测速失败的原因」，测速成功时会被清空（664 补的）。
     * 只看 status/ping 不够：失败过的节点如果后来又成功过一次、或者 status 没写进库，
     * 就会带着旧延迟留在中间——用户看到的「延迟排序混进不通的节点」就是这批。
     */
    private static boolean measured(Object proxy) {
        return statusOf(proxy) == 1 && pingOf(proxy) > 0 && errorOf(proxy) == null;
    }

    private static String errorOf(Object proxy) {
        Object value = invoke(proxy, "getError");
        if (!(value instanceof String)) return null;
        String text = ((String) value).trim();
        return text.isEmpty() ? null : text;
    }

    /** 订阅顺序比较：userOrder 升序，同值按 id。 */
    private static int compareSubscription(Object left, Object right) {
        int byOrder = Long.compare(orderOf(left), orderOf(right));
        if (byOrder != 0) return byOrder;
        return Long.compare(idOf(left), idOf(right));
    }

    /** 切换排序方式并立即应用；返回切换后的状态。 */
    public static boolean toggle(Object adapter) {
        byLatency = !byLatency;
        applyTo(adapter);
        return byLatency;
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    public static boolean applyTo(Object adapter) {
        if (adapter == null) return false;
        try {
            Method getList = adapter.getClass().getMethod("getList");
            Object current = getList.invoke(adapter);
            if (!(current instanceof List)) return false;
            List<Object> sorted = new ArrayList<>((List<Object>) current);
            Collections.sort(sorted, byLatency ? LATENCY : SUBSCRIPTION);
            measuredCount = countMeasured(sorted);
            try {
                adapter.getClass().getMethod("submit", List.class).invoke(adapter, sorted);
            } catch (Throwable submitError) {
                // submit 走不通就直接换列表再通知刷新，保证界面一定换序
                if (!field(adapter, "list", sorted)) throw submitError;
                adapter.getClass().getMethod("notifyDataSetChanged").invoke(adapter);
                lastStatus = "n=" + sorted.size() + " m=" + measuredCount + " fb";
                record("applyTo fallback (submit failed): " + submitError);
                SortDump.write(app(), "apply-fallback", adapter, current, sorted);
                return true;
            }
            lastStatus = "n=" + sorted.size() + " m=" + measuredCount;
            SortDump.write(app(), "apply", adapter, current, sorted);
            return true;
        } catch (Throwable error) {
            lastStatus = "err:" + error.getClass().getSimpleName();
            record("applyTo failed: " + error);
            return false;
        }
    }

    private static final Comparator<Object> SUBSCRIPTION = new Comparator() {
        @Override
        public int compare(Object left, Object right) {
            return compareSubscription(left, right);
        }
    };

    private static final Comparator<Object> LATENCY = new Comparator() {
        @Override
        public int compare(Object left, Object right) {
            boolean lm = measured(left);
            boolean rm = measured(right);
            if (lm != rm) return lm ? -1 : 1;
            if (lm) {
                int byPing = Integer.compare(pingOf(left), pingOf(right));
                if (byPing != 0) return byPing;
            }
            return compareSubscription(left, right);
        }
    };

    private static final android.os.Handler MAIN =
        new android.os.Handler(android.os.Looper.getMainLooper());
    private static Runnable pending;
    private static Object pendingAdapter;

    /**
     * 单行延迟变化后调用：延迟排序下延迟值变了就该换位置，
     * 否则原地留下的旧位置会和新延迟打架（出现高延迟/未测夹在中间）。
     * 300ms 去抖，避免测速过程中反复整表重绑。
     */
    public static void onRowUpdated(Object adapter) {
        if (adapter == null || !byLatency) return;
        // 全测进行中：行会连续刷新，交给测完那次 submit 重排，避免中途整表跳动
        if (runningTest()) return;
        synchronized (NodeSortHelper.class) {
            pendingAdapter = adapter;
            if (pending != null) MAIN.removeCallbacks(pending);
            pending = new Runnable() {
                @Override
                public void run() {
                    Object target;
                    synchronized (NodeSortHelper.class) {
                        pending = null;
                        target = pendingAdapter;
                        pendingAdapter = null;
                    }
                    applyTo(target);
                }
            };
            MAIN.postDelayed(pending, 300L);
        }
    }

    /** 全测进行中返回 true（DataStore.getRunningTest），拿不到就当 false。 */
    private static boolean runningTest() {
        try {
            Class<?> type = Class.forName("io.nekohasekai.sagernet.database.DataStore");
            Object store = type.getField("INSTANCE").get(null);
            Object value = type.getMethod("getRunningTest").invoke(store);
            return value instanceof Boolean && ((Boolean) value).booleanValue();
        } catch (Throwable ignored) {
            return false;
        }
    }

    static android.content.Context app() {
        try {
            return (android.content.Context) Class.forName("io.nekohasekai.sagernet.ktx.UtilsKt")
                .getMethod("getApp").invoke(null);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int countMeasured(List<Object> list) {
        int count = 0;
        for (Object item : list) {
            if (measured(item)) count++;
        }
        return count;
    }

    public static int measuredCount() { return measuredCount; }

    public static String lastStatus() { return lastStatus; }

    private static void record(String message) {
        try {
            android.util.Log.w("JJSort", message);
            android.content.Context context = (android.content.Context) Class.forName("io.nekohasekai.sagernet.ktx.UtilsKt")
                .getMethod("getApp").invoke(null);
            java.io.File directory = context.getCacheDir();
            if (!new java.io.File(directory, "diagnostic-recording").exists()) return;
            try (java.io.FileOutputStream stream =
                     new java.io.FileOutputStream(new java.io.File(directory, "diagnostic.log"), true)) {
                stream.write((System.currentTimeMillis() + " [JJSort] " + message + "\n").getBytes("UTF-8"));
            }
        } catch (Throwable ignored) {
        }
    }

    /** 从 Activity 的视图树里找节点列表的 adapter，绕开 FragmentManager。 */
    public static Object findAdapter(android.app.Activity activity) {
        if (activity == null) return null;
        try {
            android.view.Window window = activity.getWindow();
            if (window == null) return null;
            return search(window.getDecorView());
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Object search(Object view) {
        if (view == null) return null;
        try {
            Object adapter = view.getClass().getMethod("getAdapter").invoke(view);
            if (adapter != null && adapter.getClass().getSimpleName().contains("NodeAdapter")) {
                return adapter;
            }
        } catch (Throwable ignored) {
        }
        if (!(view instanceof android.view.ViewGroup)) return null;
        android.view.ViewGroup group = (android.view.ViewGroup) view;
        for (int index = 0; index < group.getChildCount(); index++) {
            Object found = search(group.getChildAt(index));
            if (found != null) return found;
        }
        return null;
    }

    /** 节点列表每次刷新时调用：按当前排序方式重排。 */
    @SuppressWarnings({"unchecked", "rawtypes"})
    public static java.util.List sortList(android.content.Context context, java.util.List input) {
        if (input == null) return input;
        ensureLoaded(context);
        try {
            java.util.List<Object> result = new ArrayList<>(input);
            Collections.sort(result, byLatency ? LATENCY : SUBSCRIPTION);
            measuredCount = countMeasured(result);
            return result;
        } catch (Throwable error) {
            lastStatus = "sort-err:" + error.getClass().getSimpleName();
            record("sortList failed: " + error);
            return input;
        }
    }

    /** 界面初始化后应用上次的排序选择。 */
    public static void restore(android.app.Activity activity) {
        if (activity == null) return;
        load(activity);
        Object adapter = findAdapter(activity);
        if (adapter != null) applyTo(adapter);
    }

    /**
     * 从抽屉里点一下：切换排序并刷新列表；返回是否当场应用成功。
     * 先保存再应用——列表还没就绪时也不丢状态，下一次列表刷新（submit）就会按新模式排。
     */
    public static boolean toggleFromActivity(android.app.Activity activity) {
        load(activity);
        byLatency = !byLatency;
        save(activity);
        Object adapter = findAdapter(activity);
        if (adapter == null) {
            record("toggle: no adapter, saved byLatency=" + byLatency);
            return false;
        }
        boolean applied = applyTo(adapter);
        record("toggle: byLatency=" + byLatency + " applied=" + applied);
        return applied;
    }
}
