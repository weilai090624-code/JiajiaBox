.class public final Lio/nekohasekai/sagernet/ui/NodeSortHelper;
.super Ljava/lang/Object;
.source "NodeSortHelper.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "by_latency"

.field private static final LATENCY:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREFS:Ljava/lang/String; = "jj_node_sort"

.field private static final SUBSCRIPTION:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static byLatency:Z

.field private static initialized:Z

.field private static pending:Ljava/lang/Runnable;

.field private static pendingAdapter:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 23
    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 144
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    .line 151
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    .line 165
    new-instance v0, Landroid/os/Handler;

    .line 166
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    .line 165
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 2

    .line 19
    invoke-static {p0, p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ljava/lang/Object;)Z
    .registers 1

    .line 19
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measured(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ljava/lang/Object;)I
    .registers 1

    .line 19
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$302(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 19
    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .registers 1

    .line 19
    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$402(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 19
    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;

    return-object p0
.end method

.method public static applyTo(Ljava/lang/Object;)Z
    .registers 8

    .line 130
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 132
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getList"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 133
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 134
    instance-of v2, v1, Ljava/util/List;

    if-nez v2, :cond_1b

    return v0

    .line 135
    :cond_1b
    new-instance v2, Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 136
    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v1, :cond_29

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_2b

    :cond_29
    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_2b
    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 137
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "submit"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/util/List;

    aput-object v6, v5, v0

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v2, v3, v0

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_46
    .catchall {:try_start_4 .. :try_end_46} :catchall_47

    .line 138
    return v4

    .line 139
    :catchall_47
    move-exception p0

    .line 140
    return v0
.end method

.method public static byLatency()Z
    .registers 1

    .line 25
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return v0
.end method

.method private static compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    .line 116
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 117
    if-eqz v0, :cond_f

    return v0

    .line 118
    :cond_f
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .registers 2

    .line 29
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    if-nez v0, :cond_e

    if-nez p0, :cond_7

    goto :goto_e

    .line 30
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 31
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 32
    return-void

    .line 29
    :cond_e
    :goto_e
    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 61
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 62
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 64
    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 65
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 66
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_13} :catch_16
    .catchall {:try_start_7 .. :try_end_13} :catchall_14

    return-object p0

    .line 69
    :catchall_14
    move-exception p0

    .line 70
    return-object v1

    .line 67
    :catch_16
    move-exception v1

    .line 68
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 71
    goto :goto_4

    .line 73
    :cond_1c
    return-object v1
.end method

.method public static findAdapter(Landroid/app/Activity;)Ljava/lang/Object;
    .registers 2

    .line 212
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 214
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 215
    if-nez p0, :cond_b

    return-object v0

    .line 216
    :cond_b
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_14

    return-object p0

    .line 217
    :catchall_14
    move-exception p0

    .line 218
    return-object v0
.end method

.method private static idOf(Ljava/lang/Object;)J
    .registers 3

    .line 85
    const-string v0, "getId"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 86
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 87
    :cond_11
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 78
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return-object p0

    .line 79
    :catchall_12
    move-exception p0

    .line 80
    const/4 p0, 0x0

    return-object p0
.end method

.method public static label()Ljava/lang/String;
    .registers 1

    .line 52
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v0, :cond_7

    const-string v0, "\u5ef6\u8fdf\u6392\u5e8f"

    goto :goto_9

    :cond_7
    const-string v0, "\u8ba2\u9605\u987a\u5e8f"

    :goto_9
    return-object v0
.end method

.method private static load(Landroid/content/Context;)V
    .registers 3

    .line 35
    if-nez p0, :cond_3

    return-void

    .line 37
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "by_latency"

    .line 38
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    .line 40
    goto :goto_14

    .line 39
    :catchall_13
    move-exception p0

    .line 41
    :goto_14
    return-void
.end method

.method private static measured(Ljava/lang/Object;)Z
    .registers 3

    .line 111
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->statusOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    return v1
.end method

.method public static onRowUpdated(Ljava/lang/Object;)V
    .registers 5

    .line 176
    if-eqz p0, :cond_33

    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-nez v0, :cond_7

    goto :goto_33

    .line 178
    :cond_7
    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->runningTest()Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 179
    :cond_e
    const-class v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;

    monitor-enter v0

    .line 180
    :try_start_11
    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;

    .line 181
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    if-eqz p0, :cond_1e

    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 182
    :cond_1e
    new-instance p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;

    invoke-direct {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;-><init>()V

    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    .line 194
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 195
    monitor-exit v0

    .line 196
    return-void

    .line 195
    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_11 .. :try_end_32} :catchall_30

    throw p0

    .line 176
    :cond_33
    :goto_33
    return-void
.end method

.method private static orderOf(Ljava/lang/Object;)J
    .registers 3

    .line 92
    const-string v0, "getUserOrder"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 93
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 94
    :cond_11
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static pingOf(Ljava/lang/Object;)I
    .registers 2

    .line 98
    const-string v0, "getPing"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 99
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 100
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method public static restore(Landroid/app/Activity;)V
    .registers 1

    .line 256
    if-nez p0, :cond_3

    return-void

    .line 257
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 258
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    .line 259
    if-eqz p0, :cond_f

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 260
    :cond_f
    return-void
.end method

.method private static runningTest()Z
    .registers 5

    .line 201
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "io.nekohasekai.sagernet.database.DataStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 202
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 203
    const-string v3, "getRunningTest"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 204
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_2d

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_2e

    if-eqz v1, :cond_2d

    const/4 v0, 0x1

    :cond_2d
    return v0

    .line 205
    :catchall_2e
    move-exception v1

    .line 206
    return v0
.end method

.method private static save(Landroid/content/Context;)V
    .registers 3

    .line 44
    if-nez p0, :cond_3

    return-void

    .line 46
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 47
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "by_latency"

    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1a

    .line 49
    goto :goto_1b

    .line 48
    :catchall_1a
    move-exception p0

    .line 50
    :goto_1b
    return-void
.end method

.method private static search(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 223
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 225
    :cond_4
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getAdapter"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 226
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "NodeAdapter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_2b

    if-eqz v3, :cond_2a

    .line 227
    return-object v2

    .line 230
    :cond_2a
    goto :goto_2c

    .line 229
    :catchall_2b
    move-exception v2

    .line 231
    :goto_2c
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-nez v2, :cond_31

    return-object v0

    .line 232
    :cond_31
    check-cast p0, Landroid/view/ViewGroup;

    .line 233
    nop

    :goto_34
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_48

    .line 234
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 235
    if-eqz v2, :cond_45

    return-object v2

    .line 233
    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 237
    :cond_48
    return-object v0
.end method

.method public static sortList(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 243
    if-nez p1, :cond_3

    return-object p1

    .line 244
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 246
    :try_start_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 247
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v0, :cond_12

    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_14

    :cond_12
    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_14
    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_18

    .line 248
    return-object p0

    .line 249
    :catchall_18
    move-exception p0

    .line 250
    return-object p1
.end method

.method private static statusOf(Ljava/lang/Object;)I
    .registers 2

    .line 104
    const-string v0, "getStatus"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 105
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 106
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method public static title(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 56
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u8282\u70b9\u6392\u5e8f \u00b7 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->label()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toggle(Ljava/lang/Object;)Z
    .registers 2

    .line 123
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 124
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 125
    sget-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return p0
.end method

.method public static toggleFromActivity(Landroid/app/Activity;)Z
    .registers 5

    .line 264
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 265
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v0

    .line 266
    const/4 v1, 0x0

    if-nez v0, :cond_b

    return v1

    .line 267
    :cond_b
    sget-boolean v2, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    sput-boolean v2, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 268
    invoke-static {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 269
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->save(Landroid/content/Context;)V

    .line 270
    return v3

    .line 272
    :cond_1b
    sget-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/2addr p0, v3

    sput-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 273
    return v1
.end method
