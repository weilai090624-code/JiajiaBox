.class public final Lio/nekohasekai/sagernet/ui/DrawerMorph;
.super Ljava/lang/Object;
.source "DrawerMorph.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/nekohasekai/sagernet/ui/DrawerMorph$State;
    }
.end annotation


# static fields
.field private static final CLOSE_MS:J = 0x1e0L

.field private static final FRACTION:Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat<",
            "Lio/nekohasekai/sagernet/ui/DrawerMorph$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final OPEN_MS:J = 0x276L

.field private static final STATE_TAG:I = 0x7f0a0f48


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    new-instance v0, Lio/nekohasekai/sagernet/ui/DrawerMorph$1;

    const-string v1, "jjFraction"

    invoke-direct {v0, v1}, Lio/nekohasekai/sagernet/ui/DrawerMorph$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/nekohasekai/sagernet/ui/DrawerMorph;->FRACTION:Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;
    .registers 1

    .line 35
    sget-object v0, Lio/nekohasekai/sagernet/ui/DrawerMorph;->FRACTION:Landroidx/dynamicanimation/animation/DynamicAnimation$FloatPropertyCompat;

    return-object v0
.end method

.method static synthetic access$100(Landroid/widget/FrameLayout$LayoutParams;IILandroid/view/View;)V
    .registers 4

    .line 35
    invoke-static {p0, p1, p2, p3}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->setPhysicalMargins(Landroid/widget/FrameLayout$LayoutParams;IILandroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Landroid/view/View;)Lio/nekohasekai/sagernet/ui/DrawerMorph$State;
    .registers 1

    .line 35
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->state(Landroid/view/View;)Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/view/View;)V
    .registers 1

    .line 35
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->dropPaletteCache(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$400(Landroid/view/View;)V
    .registers 1

    .line 35
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->resetTransform(Landroid/view/View;)V

    return-void
.end method

.method private static dropCache(Ljava/util/Map;Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 218
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a

    .line 220
    check-cast p1, Landroid/view/ViewGroup;

    .line 221
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1a

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {p0, v1}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->dropCache(Ljava/util/Map;Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 223
    :cond_1a
    return-void
.end method

.method private static dropPaletteCache(Landroid/view/View;)V
    .registers 3

    .line 211
    :try_start_0
    const-class v0, Lio/nekohasekai/sagernet/ui/RosePalette;

    const-string v1, "states"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 212
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 213
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 214
    if-eqz v0, :cond_1a

    invoke-static {v0, p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->dropCache(Ljava/util/Map;Landroid/view/View;)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 215
    :catchall_19
    move-exception p0

    :cond_1a
    :goto_1a
    nop

    .line 216
    return-void
.end method

.method private static lerp(IIF)I
    .registers 4

    .line 231
    int-to-float v0, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static reset(Lio/nekohasekai/sagernet/ui/JJGlassCapsule;)V
    .registers 2

    .line 69
    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->state(Landroid/view/View;)Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->stop(Z)V

    :cond_a
    return-void
.end method

.method private static resetTransform(Landroid/view/View;)V
    .registers 2

    .line 230
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static setPhysicalMargins(Landroid/widget/FrameLayout$LayoutParams;IILandroid/view/View;)V
    .registers 5

    .line 226
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/4 p2, 0x0

    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 227
    invoke-virtual {p3}, Landroid/view/View;->getLayoutDirection()I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 228
    :goto_12
    if-eqz v0, :cond_16

    const/4 p3, 0x0

    goto :goto_17

    :cond_16
    move p3, p1

    :goto_17
    invoke-virtual {p0, p3}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 229
    return-void
.end method

.method public static start(Lio/nekohasekai/sagernet/ui/JJGlassCapsule;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;ZLkotlin/jvm/functions/Function0;)Landroid/animation/ValueAnimator;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/nekohasekai/sagernet/ui/JJGlassCapsule;",
            "Landroid/view/ViewGroup;",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "*>;)",
            "Landroid/animation/ValueAnimator;"
        }
    .end annotation

    .line 46
    move-object/from16 v0, p4

    invoke-static/range {p0 .. p0}, Lio/nekohasekai/sagernet/ui/DrawerMorph;->state(Landroid/view/View;)Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    move-result-object v14

    .line 48
    if-eqz p6, :cond_c

    if-eqz p3, :cond_c

    const/4 v1, 0x0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 49
    :goto_e
    if-nez p3, :cond_12

    const/4 v2, -0x1

    goto :goto_18

    :cond_12
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 51
    :goto_18
    if-eqz v14, :cond_39

    .line 52
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, v14, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->current:Landroid/graphics/Rect;

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget-object v2, v14, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->page:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v2

    iget v3, v14, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->menuWidth:I

    .line 53
    new-instance v4, Landroid/graphics/Rect;

    iget-object v5, v14, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->layout:Landroid/graphics/Rect;

    invoke-direct {v4, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    const/4 v5, 0x0

    invoke-virtual {v14, v5}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->stop(Z)V

    move-object v6, v1

    move v11, v2

    move v12, v3

    move-object v8, v4

    goto :goto_6c

    .line 55
    :cond_39
    invoke-virtual/range {p0 .. p0}, Lio/nekohasekai/sagernet/ui/JJGlassCapsule;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 56
    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-lez v4, :cond_46

    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_4a

    :cond_46
    invoke-virtual/range {p0 .. p0}, Lio/nekohasekai/sagernet/ui/JJGlassCapsule;->getWidth()I

    move-result v4

    :goto_4a
    iget v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-lez v5, :cond_51

    iget v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    goto :goto_55

    :cond_51
    invoke-virtual/range {p0 .. p0}, Lio/nekohasekai/sagernet/ui/JJGlassCapsule;->getHeight()I

    move-result v5

    .line 57
    :goto_55
    new-instance v6, Landroid/graphics/Rect;

    iget v7, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v8, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v9, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v9, v4

    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v3, v5

    invoke-direct {v6, v7, v8, v9, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 58
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v6}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move v11, v1

    move v12, v2

    move-object v8, v3

    .line 60
    :goto_6c
    invoke-virtual {v8, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 61
    new-instance v15, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    new-instance v9, Landroid/graphics/Rect;

    move-object/from16 v0, p5

    invoke-direct {v9, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v10, p6

    move-object/from16 v13, p7

    invoke-direct/range {v1 .. v14}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;-><init>(Lio/nekohasekai/sagernet/ui/JJGlassCapsule;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;ZFILkotlin/jvm/functions/Function0;Lio/nekohasekai/sagernet/ui/DrawerMorph$State;)V

    .line 63
    const v0, 0x7f0a0f48

    move-object/from16 v1, p0

    invoke-virtual {v1, v0, v15}, Lio/nekohasekai/sagernet/ui/JJGlassCapsule;->setTag(ILjava/lang/Object;)V

    .line 64
    :try_start_95
    invoke-virtual {v15}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->prepare()V
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_95 .. :try_end_98} :catch_9b

    .line 65
    iget-object v0, v15, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->animator:Landroid/animation/ValueAnimator;

    return-object v0

    .line 64
    :catch_9b
    move-exception v0

    move-object v1, v0

    const/4 v0, 0x1

    invoke-virtual {v15, v0}, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;->stop(Z)V

    throw v1
.end method

.method private static state(Landroid/view/View;)Lio/nekohasekai/sagernet/ui/DrawerMorph$State;
    .registers 2

    .line 42
    const v0, 0x7f0a0f48

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    if-eqz v0, :cond_e

    check-cast p0, Lio/nekohasekai/sagernet/ui/DrawerMorph$State;

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return-object p0
.end method
