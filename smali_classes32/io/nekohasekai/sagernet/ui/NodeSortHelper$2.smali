.class Lio/nekohasekai/sagernet/ui/NodeSortHelper$2;
.super Ljava/lang/Object;
.source "NodeSortHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/nekohasekai/sagernet/ui/NodeSortHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 201
    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measured(Ljava/lang/Object;)Z
    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$100(Ljava/lang/Object;)Z

    move-result v0

    .line 202
    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measured(Ljava/lang/Object;)Z
    invoke-static {p2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$100(Ljava/lang/Object;)Z

    move-result v1

    .line 203
    if-eq v0, v1, :cond_10

    if-eqz v0, :cond_e

    const/4 p1, -0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x1

    :goto_f
    return p1

    .line 204
    :cond_10
    if-eqz v0, :cond_21

    .line 205
    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I
    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$200(Ljava/lang/Object;)I

    move-result v0

    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pingOf(Ljava/lang/Object;)I
    invoke-static {p2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$200(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    .line 206
    if-eqz v0, :cond_21

    return v0

    .line 208
    :cond_21
    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I
    invoke-static {p1, p2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$000(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
