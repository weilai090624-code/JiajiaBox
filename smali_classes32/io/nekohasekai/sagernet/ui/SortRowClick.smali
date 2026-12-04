.class public final Lio/nekohasekai/sagernet/ui/SortRowClick;
.super Ljava/lang/Object;
.source "SortRowClick.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static taps:I


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final label:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const/4 v0, 0x0

    sput v0, Lio/nekohasekai/sagernet/ui/SortRowClick;->taps:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lio/nekohasekai/sagernet/ui/SortRowClick;->activity:Landroid/app/Activity;

    .line 14
    iput-object p2, p0, Lio/nekohasekai/sagernet/ui/SortRowClick;->label:Landroid/widget/TextView;

    .line 15
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 21
    sget v0, Lio/nekohasekai/sagernet/ui/SortRowClick;->taps:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lio/nekohasekai/sagernet/ui/SortRowClick;->taps:I

    .line 22
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "click#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lio/nekohasekai/sagernet/ui/SortRowClick;->taps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1, v1}, Lio/nekohasekai/sagernet/ui/SortDump;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    const-string p1, "clicked"

    const-string v0, "JJSort"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    iget-object p1, p0, Lio/nekohasekai/sagernet/ui/SortRowClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->toggleFromActivity(Landroid/app/Activity;)Z

    move-result p1

    .line 25
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applied="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " label="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    iget-object p1, p0, Lio/nekohasekai/sagernet/ui/SortRowClick;->label:Landroid/widget/TextView;

    if-eqz p1, :cond_8e

    .line 27
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u8282\u70b9\u6392\u5e8f \u00b7 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->label()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 28
    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->lastStatus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->byLatency()Z

    move-result v0

    if-eqz v0, :cond_85

    invoke-static {}, Lio/nekohasekai/sagernet/ui/NodeSortHelper;->measuredCount()I

    move-result v0

    if-nez v0, :cond_85

    .line 30
    const-string v0, " \u5148\u6d4b\u901f"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    :cond_85
    iget-object v0, p0, Lio/nekohasekai/sagernet/ui/SortRowClick;->label:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    :cond_8e
    return-void
.end method
