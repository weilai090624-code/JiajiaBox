.class Lio/nekohasekai/sagernet/ui/NodeSortHelper$1;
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

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 147
    # invokes: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->compareSubscription(Ljava/lang/Object;Ljava/lang/Object;)I
    invoke-static {p1, p2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$000(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
