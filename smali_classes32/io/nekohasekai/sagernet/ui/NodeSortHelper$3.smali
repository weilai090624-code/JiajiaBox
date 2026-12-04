.class Lio/nekohasekai/sagernet/ui/NodeSortHelper$3;
.super Ljava/lang/Object;
.source "NodeSortHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/nekohasekai/sagernet/ui/NodeSortHelper;->onRowUpdated(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 186
    const-class v0, Lio/nekohasekai/sagernet/ui/NodeSortHelper;

    monitor-enter v0

    .line 187
    const/4 v1, 0x0

    :try_start_4
    # setter for: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pending:Ljava/lang/Runnable;
    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$302(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 188
    # getter for: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;
    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$400()Ljava/lang/Object;

    move-result-object v2

    .line 189
    # setter for: Lio/nekohasekai/sagernet/ui/NodeSortHelper;->pendingAdapter:Ljava/lang/Object;
    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->access$402(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    .line 191
    invoke-static {v2}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->applyTo(Ljava/lang/Object;)Z

    .line 192
    return-void

    .line 190
    :catchall_13
    move-exception v1

    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v1
.end method
