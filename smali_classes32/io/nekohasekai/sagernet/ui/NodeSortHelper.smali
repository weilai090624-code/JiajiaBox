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

.field private static lastStatus:Ljava/lang/String;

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

    .line 26
    const-string v1, "-"

    sput-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    .line 27
    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 191
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    .line 198
    new-instance v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    .line 212
    new-instance v0, Landroid/os/Handler;

    .line 213
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    .line 212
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

.method static app()Landroid/content/Context;
    .registers 5

    .line 259
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "io.nekohasekai.sagernet.ktx.UtilsKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getApp"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 260
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    .line 259
    return-object v1

    .line 261
    :catchall_19
    move-exception v1

    .line 262
    return-object v0
.end method

.method public static applyTo(Ljava/lang/Object;)Z
    .registers 10

    .line 164
    const-string v0, " m="

    const-string v1, "n="

    const/4 v2, 0x0

    if-nez p0, :cond_8

    return v2

    .line 166
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getList"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 167
    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 168
    instance-of v4, v3, Ljava/util/List;

    if-nez v4, :cond_1f

    return v2

    .line 169
    :cond_1f
    new-instance v4, Ljava/util/ArrayList;

    check-cast v3, Ljava/util/List;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 170
    sget-boolean v3, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v3, :cond_2d

    sget-object v3, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_2f

    :cond_2d
    sget-object v3, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_2f
    invoke-static {v4, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 171
    invoke-static {v4}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->countMeasured(Ljava/util/List;)I

    move-result v3

    sput v3, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_cc

    .line 173
    const/4 v3, 0x1

    :try_start_39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "submit"

    new-array v7, v3, [Ljava/lang/Class;

    const-class v8, Ljava/util/List;

    aput-object v8, v7, v2

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v2

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_39 .. :try_end_50} :catchall_73

    .line 181
    nop

    .line 182
    :try_start_51
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    .line 183
    return v3

    .line 174
    :catchall_73
    move-exception v5

    .line 176
    const-string v6, "list"

    invoke-static {p0, v6, v4}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->field(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_cb

    .line 177
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "notifyDataSetChanged"

    new-array v8, v2, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v6, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " fb"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    .line 179
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyTo fallback (submit failed): "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 180
    return v3

    .line 176
    :cond_cb
    throw v5
    :try_end_cc
    .catchall {:try_start_51 .. :try_end_cc} :catchall_cc

    .line 184
    :catchall_cc
    move-exception p0

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "err:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyTo failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 187
    return v2
.end method

.method public static byLatency()Z
    .registers 1

    .line 29
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return v0
.end method

.method private static compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    .line 150
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->orderOf(Ljava/lang/Object;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 151
    if-eqz v0, :cond_f

    return v0

    .line 152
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

    .line 267
    nop

    .line 268
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 269
    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measured(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    add-int/lit8 v0, v0, 0x1

    .line 270
    :cond_18
    goto :goto_6

    .line 271
    :cond_19
    return v0
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .registers 2

    .line 33
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    if-nez v0, :cond_e

    if-nez p0, :cond_7

    goto :goto_e

    .line 34
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->initialized:Z

    .line 35
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 36
    return-void

    .line 33
    :cond_e
    :goto_e
    return-void
.end method

.method private static errorOf(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 142
    const-string v0, "getError"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 143
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 144
    :cond_c
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    move-object v1, p0

    :goto_1a
    return-object v1
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 83
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 85
    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 86
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 87
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_13} :catch_16
    .catchall {:try_start_7 .. :try_end_13} :catchall_14

    return-object p0

    .line 90
    :catchall_14
    move-exception p0

    .line 91
    return-object v1

    .line 88
    :catch_16
    move-exception v1

    .line 89
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 92
    goto :goto_4

    .line 94
    :cond_1c
    return-object v1
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 7

    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 66
    :goto_4
    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 68
    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 69
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 70
    invoke-virtual {v2, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_12} :catch_15
    .catchall {:try_start_7 .. :try_end_12} :catchall_13

    .line 71
    return v3

    .line 74
    :catchall_13
    move-exception p0

    .line 75
    return v1

    .line 72
    :catch_15
    move-exception v1

    .line 73
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 76
    goto :goto_4

    .line 78
    :cond_1b
    return v1
.end method

.method public static findAdapter(Landroid/app/Activity;)Ljava/lang/Object;
    .registers 2

    .line 295
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 297
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 298
    if-nez p0, :cond_b

    return-object v0

    .line 299
    :cond_b
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_14

    return-object p0

    .line 300
    :catchall_14
    move-exception p0

    .line 301
    return-object v0
.end method

.method private static idOf(Ljava/lang/Object;)J
    .registers 3

    .line 106
    const-string v0, "getId"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 107
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 108
    :cond_11
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 99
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

    .line 100
    :catchall_12
    move-exception p0

    .line 101
    const/4 p0, 0x0

    return-object p0
.end method

.method public static label()Ljava/lang/String;
    .registers 1

    .line 56
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v0, :cond_7

    const-string v0, "\u5ef6\u8fdf\u6392\u5e8f"

    goto :goto_9

    :cond_7
    const-string v0, "\u8ba2\u9605\u987a\u5e8f"

    :goto_9
    return-object v0
.end method

.method public static lastStatus()Ljava/lang/String;
    .registers 1

    .line 276
    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    return-object v0
.end method

.method private static load(Landroid/content/Context;)V
    .registers 3

    .line 39
    if-nez p0, :cond_3

    return-void

    .line 41
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "by_latency"

    .line 42
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    .line 44
    goto :goto_14

    .line 43
    :catchall_13
    move-exception p0

    .line 45
    :goto_14
    return-void
.end method

.method private static measured(Ljava/lang/Object;)Z
    .registers 3

    .line 138
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->statusOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_14

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->errorOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_14

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    return v1
.end method

.method public static measuredCount()I
    .registers 1

    .line 274
    sget v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I

    return v0
.end method

.method public static onRowUpdated(Ljava/lang/Object;)V
    .registers 5

    .line 223
    if-eqz p0, :cond_33

    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-nez v0, :cond_7

    goto :goto_33

    .line 225
    :cond_7
    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->runningTest()Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 226
    :cond_e
    const-class v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;

    monitor-enter v0

    .line 227
    :try_start_11
    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;

    .line 228
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    if-eqz p0, :cond_1e

    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 229
    :cond_1e
    new-instance p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;

    invoke-direct {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;-><init>()V

    sput-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    .line 241
    sget-object p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 242
    monitor-exit v0

    .line 243
    return-void

    .line 242
    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_11 .. :try_end_32} :catchall_30

    throw p0

    .line 223
    :cond_33
    :goto_33
    return-void
.end method

.method private static orderOf(Ljava/lang/Object;)J
    .registers 3

    .line 113
    const-string v0, "getUserOrder"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 114
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 115
    :cond_11
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->idOf(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static pingOf(Ljava/lang/Object;)I
    .registers 2

    .line 119
    const-string v0, "getPing"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 120
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 121
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method private static record(Ljava/lang/String;)V
    .registers 5

    .line 280
    :try_start_0
    const-string v0, "JJSort"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    const-string v0, "io.nekohasekai.sagernet.ktx.UtilsKt"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getApp"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 282
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 283
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 284
    new-instance v1, Ljava/io/File;

    const-string v2, "diagnostic-recording"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2f

    return-void

    .line 285
    :cond_2f
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "diagnostic.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {v1, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_74

    .line 287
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

    .line 288
    :try_start_66
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_74

    .line 290
    goto :goto_75

    .line 285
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

    .line 289
    :catchall_74
    move-exception p0

    .line 291
    :goto_75
    return-void
.end method

.method public static restore(Landroid/app/Activity;)V
    .registers 1

    .line 342
    if-nez p0, :cond_3

    return-void

    .line 343
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 344
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    .line 345
    if-eqz p0, :cond_f

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 346
    :cond_f
    return-void
.end method

.method private static runningTest()Z
    .registers 5

    .line 248
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "io.nekohasekai.sagernet.database.DataStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 249
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 250
    const-string v3, "getRunningTest"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 251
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

    .line 252
    :catchall_2e
    move-exception v1

    .line 253
    return v0
.end method

.method private static save(Landroid/content/Context;)V
    .registers 3

    .line 48
    if-nez p0, :cond_3

    return-void

    .line 50
    :cond_3
    :try_start_3
    const-string v0, "jj_node_sort"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 51
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "by_latency"

    sget-boolean v1, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1a

    .line 53
    goto :goto_1b

    .line 52
    :catchall_1a
    move-exception p0

    .line 54
    :goto_1b
    return-void
.end method

.method private static search(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 306
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 308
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

    .line 309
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

    .line 310
    return-object v2

    .line 313
    :cond_2a
    goto :goto_2c

    .line 312
    :catchall_2b
    move-exception v2

    .line 314
    :goto_2c
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-nez v2, :cond_31

    return-object v0

    .line 315
    :cond_31
    check-cast p0, Landroid/view/ViewGroup;

    .line 316
    nop

    :goto_34
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_48

    .line 317
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->search(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 318
    if-eqz v2, :cond_45

    return-object v2

    .line 316
    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 320
    :cond_48
    return-object v0
.end method

.method public static sortList(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 326
    if-nez p1, :cond_3

    return-object p1

    .line 327
    :cond_3
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 329
    :try_start_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 330
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    if-eqz v0, :cond_12

    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->LATENCY:Ljava/util/Comparator;

    goto :goto_14

    :cond_12
    sget-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->SUBSCRIPTION:Ljava/util/Comparator;

    :goto_14
    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 331
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->countMeasured(Ljava/util/List;)I

    move-result v0

    sput v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount:I
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_1e

    .line 332
    return-object p0

    .line 333
    :catchall_1e
    move-exception p0

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sort-err:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus:Ljava/lang/String;

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sortList failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->record(Ljava/lang/String;)V

    .line 336
    return-object p1
.end method

.method private static statusOf(Ljava/lang/Object;)I
    .registers 2

    .line 125
    const-string v0, "getStatus"

    invoke-static {p0, v0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 126
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_11

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 127
    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method public static title(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 60
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->ensureLoaded(Landroid/content/Context;)V

    .line 61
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

    .line 157
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 158
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 159
    sget-boolean p0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    return p0
.end method

.method public static toggleFromActivity(Landroid/app/Activity;)Z
    .registers 3

    .line 353
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->load(Landroid/content/Context;)V

    .line 354
    sget-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency:Z

    .line 355
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->save(Landroid/content/Context;)V

    .line 356
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->findAdapter(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    .line 357
    if-nez p0, :cond_2c

    .line 358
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

    .line 359
    const/4 p0, 0x0

    return p0

    .line 361
    :cond_2c
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    move-result p0

    .line 362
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

    .line 363
    return p0
.end method
