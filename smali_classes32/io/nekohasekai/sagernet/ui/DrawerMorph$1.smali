.class Lio/nekohasekai/sagernet/ui/DrawerMorph$1;
.super Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;
.source "DrawerMorph.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/nekohasekai/sagernet/ui/DrawerMorph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat<",
        "Lio/nekohasekai/sagernet/ui/DrawerMorph$State;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValue(Lio/nekohasekai/sagernet/ui/DrawerMorph$State;)F
    .registers 2

    .line 39
    iget p1, p1, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->fraction:F

    return p1
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)F
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 38
    check-cast p1, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    invoke-virtual {p0, p1}, Lio/nekohasekai/sagernet/ui/DrawerMorph$1;->getValue(Lio/nekohasekai/sagernet/ui/DrawerMorph$State;)F

    move-result p1

    return p1
.end method

.method public setValue(Lio/nekohasekai/sagernet/ui/DrawerMorph$State;F)V
    .registers 4

    .line 40
    iget-boolean v0, p1, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->stopped:Z

    if-nez v0, :cond_7

    invoke-virtual {p1, p2}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->frame(F)V

    :cond_7
    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 38
    check-cast p1, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    invoke-virtual {p0, p1, p2}, Lio/nekohasekai/sagernet/ui/DrawerMorph$1;->setValue(Lio/nekohasekai/sagernet/ui/DrawerMorph$State;F)V

    return-void
.end method
