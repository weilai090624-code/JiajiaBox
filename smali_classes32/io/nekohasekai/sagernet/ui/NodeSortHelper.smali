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

.field private static measuredCount:I

.field private static pending:Ljava/lang/Runnable;

.field private static pendingAdapter:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 24
    sput v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    .line 25
    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 151
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    .line 158
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    .line 172
    new-instance v0, Landroid/os/Handler;

    .line 173
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    .line 172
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

    .line 135
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 137
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getList"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 138
    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 139
    instance-of v2, v1, Ljava/util/List;

    if-nez v2, :cond_1b

    return v0

    .line 140
    :cond_1b
    new-instance v2, Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 141
    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v1, :cond_29

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_2b

    :cond_29
    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_2b
    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 142
    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->countMeasured(Ljava/util/List;)I

    move-result v1

    sput v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    .line 143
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
    :try_end_4c
    .catchall {:try_start_4 .. :try_end_4c} :catchall_4d

    .line 144
    return v4

    .line 145
    :catchall_4d
    move-exception p0

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyTo failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 147
    return v0
.end method

.method public static byLatency()Z
    .registers 1

    .line 27
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return v0
.end method

.method private static compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    .line 121
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 122
    if-eqz v0, :cond_f

    return v0

    .line 123
    :cond_f
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static countMeasured(Ljava/util/List;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    .line 218
    nop

    .line 219
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 220
    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measured(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    add-int/lit8 v0, v0, 0x1

    .line 221
    :cond_18
    goto :goto_6

    .line 222
    :cond_19
    return v0
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .registers 2

    .line 31
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    if-nez v0, :cond_e

    if-nez p0, :cond_7

    goto :goto_e

    .line 32
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 33
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 34
    return-void

    .line 31
    :cond_e
    :goto_e
    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 64
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 66
    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 67
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 68
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_13} :catch_16
    .catchall {:try_start_7 .. :try_end_13} :catchall_14

    return-object p0

    .line 71
    :catchall_14
    move-exception p0

    .line 72
    return-object v1

    .line 69
    :catch_16
    move-exception v1

    .line 70
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 73
    goto :goto_4

    .line 75
    :cond_1c
    return-object v1
.end method

.method public static findAdapter(Landroid/app/Activity;)Ljava/lang/Object;
    .registers 2

    .line 244
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 246
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 247
    if-nez p0, :cond_b

    return-object v0

    .line 248
    :cond_b
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_14

    return-object p0

    .line 249
    :catchall_14
    move-exception p0

    .line 250
    return-object v0
.end method

.method private static idOf(Ljava/lang/Object;)J
    .registers 3

    .line 87
    const-string v0, "getId"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 88
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 89
    :cond_11
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 80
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

    .line 81
    :catchall_12
    move-exception p0

    .line 82
    const/4 p0, 0x0

    return-object p0
.end method

.method public static label()Ljava/lang/String;
    .registers 1

    .line 54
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

    .line 37
    if-nez p0, :cond_3

    return-void

    .line 39
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "by_latency"

    .line 40
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    .line 42
    goto :goto_14

    .line 41
    :catchall_13
    move-exception p0

    .line 43
    :goto_14
    return-void
.end method

.method private static measured(Ljava/lang/Object;)Z
    .registers 1

    .line 116
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method public static measuredCount()I
    .registers 1

    .line 225
    sget v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    return v0
.end method

.method public static onRowUpdated(Ljava/lang/Object;)V
    .registers 5

    .line 183
    if-eqz p0, :cond_33

    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-nez v0, :cond_7

    goto :goto_33

    .line 185
    :cond_7
    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->runningTest()Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 186
    :cond_e
    const-class v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;

    monitor-enter v0

    .line 187
    :try_start_11
    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;

    .line 188
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    if-eqz p0, :cond_1e

    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 189
    :cond_1e
    new-instance p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;

    invoke-direct {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;-><init>()V

    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    .line 201
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 202
    monitor-exit v0

    .line 203
    return-void

    .line 202
    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_11 .. :try_end_32} :catchall_30

    throw p0

    .line 183
    :cond_33
    :goto_33
    return-void
.end method

.method private static orderOf(Ljava/lang/Object;)J
    .registers 3

    .line 94
    const-string v0, "getUserOrder"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 95
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 96
    :cond_11
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static pingOf(Ljava/lang/Object;)I
    .registers 2

    .line 100
    const-string v0, "getPing"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 101
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 102
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method private static record(Ljava/lang/String;)V
    .registers 5

    .line 229
    :try_start_0
    const-string v0, "JJSort"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    const-string v0, "io.nekohasekai.sagernet.ktx.UtilsKt"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getApp"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 231
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 232
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 233
    new-instance v1, Ljava/io/File;

    const-string v2, "diagnostic-recording"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2f

    return-void

    .line 234
    :cond_2f
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "diagnostic.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {v1, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_74

    .line 236
    :try_start_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " [JJSort] "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_66
    .catchall {:try_start_3c .. :try_end_66} :catchall_6a

    .line 237
    :try_start_66
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_74

    .line 239
    goto :goto_75

    .line 234
    :catchall_6a
    move-exception p0

    :try_start_6b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_6f

    goto :goto_73

    :catchall_6f
    move-exception v0

    :try_start_70
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_73
    throw p0
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_74

    .line 238
    :catchall_74
    move-exception p0

    .line 240
    :goto_75
    return-void
.end method

.method public static restore(Landroid/app/Activity;)V
    .registers 1

    .line 289
    if-nez p0, :cond_3

    return-void

    .line 290
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 291
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    .line 292
    if-eqz p0, :cond_f

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 293
    :cond_f
    return-void
.end method

.method private static runningTest()Z
    .registers 5

    .line 208
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "io.nekohasekai.sagernet.database.DataStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 209
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 210
    const-string v3, "getRunningTest"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 211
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

    .line 212
    :catchall_2e
    move-exception v1

    .line 213
    return v0
.end method

.method private static save(Landroid/content/Context;)V
    .registers 3

    .line 46
    if-nez p0, :cond_3

    return-void

    .line 48
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 49
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "by_latency"

    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1a

    .line 51
    goto :goto_1b

    .line 50
    :catchall_1a
    move-exception p0

    .line 52
    :goto_1b
    return-void
.end method

.method private static search(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 255
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 257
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

    .line 258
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

    .line 259
    return-object v2

    .line 262
    :cond_2a
    goto :goto_2c

    .line 261
    :catchall_2b
    move-exception v2

    .line 263
    :goto_2c
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-nez v2, :cond_31

    return-object v0

    .line 264
    :cond_31
    check-cast p0, Landroid/view/ViewGroup;

    .line 265
    nop

    :goto_34
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_48

    .line 266
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 267
    if-eqz v2, :cond_45

    return-object v2

    .line 265
    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 269
    :cond_48
    return-object v0
.end method

.method public static sortList(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 275
    if-nez p1, :cond_3

    return-object p1

    .line 276
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 278
    :try_start_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 279
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v0, :cond_12

    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_14

    :cond_12
    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_14
    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 280
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->countMeasured(Ljava/util/List;)I

    move-result v0

    sput v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_1e

    .line 281
    return-object p0

    .line 282
    :catchall_1e
    move-exception p0

    .line 283
    return-object p1
.end method

.method private static statusOf(Ljava/lang/Object;)I
    .registers 2

    .line 106
    const-string v0, "getStatus"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 107
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 108
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method public static title(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 58
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 59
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

    .line 128
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 129
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 130
    sget-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return p0
.end method

.method public static toggleFromActivity(Landroid/app/Activity;)Z
    .registers 3

    .line 300
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 301
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 302
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->save(Landroid/content/Context;)V

    .line 303
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    .line 304
    if-nez p0, :cond_2c

    .line 305
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "toggle: no adapter, saved byLatency="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 306
    const/4 p0, 0x0

    return p0

    .line 308
    :cond_2c
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    move-result p0

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toggle: byLatency="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " applied="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 310
    return p0
.end method
