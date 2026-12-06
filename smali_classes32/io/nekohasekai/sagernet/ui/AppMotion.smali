.class public final Lio/nekohasekai/sagernet/ui/AppMotion;
.super Ljava/lang/Object;
.source "AppMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/nekohasekai/sagernet/ui/AppMotion$Curve;
    }
.end annotation


# static fields
.field private static final AX:D = 1.96

.field private static final AY:D = 0.15999999999999992

.field private static final BX:D = -1.92

.field private static final BY:D = -1.32

.field public static final CURVE:Landroid/view/animation/Interpolator;

.field private static final CX:D = 0.96

.field private static final CY:D = 2.16

.field private static final PRESS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "[",
            "Landroidx/dynamicanimation/animation/SpringAnimation;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRESS_DOWN:I = 0x78

.field public static final PRESS_UP:I = 0xf0

.field public static final REDUCED:I = 0xc8

.field public static final SPRING_DAMPING:F = 0.85f

.field public static final SPRING_STIFFNESS:F = 200.0f

.field public static final TRANSITION:I = 0x140

.field private static final X1:D = 0.32

.field private static final X2:D = 0.0

.field private static final Y1:D = 0.72

.field private static final Y2:D = 1.0


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lio/nekohasekai/sagernet/ui/AppMotion$Curve;

    invoke-direct {v0}, Lio/nekohasekai/sagernet/ui/AppMotion$Curve;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    .line 143
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lio/nekohasekai/sagernet/ui/AppMotion;->PRESS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static animate(Landroid/view/View;)Landroid/view/ViewPropertyAnimator;
    .registers 2

    .line 168
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    return-object p0
.end method

.method public static confirm(Landroid/view/View;)V
    .registers 2

    .line 111
    if-nez p0, :cond_3

    return-void

    .line 113
    :cond_3
    const/16 v0, 0x10

    :try_start_5
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 115
    goto :goto_a

    .line 114
    :catchall_9
    move-exception p0

    .line 116
    :goto_a
    return-void
.end method

.method private static curveDX(D)D
    .registers 6

    .line 57
    const-wide v0, 0x4017851eb851eb85L    # 5.88

    mul-double v0, v0, p0

    const-wide v2, -0x3ff147ae147ae148L    # -3.84

    add-double/2addr v0, v2

    mul-double v0, v0, p0

    const-wide p0, 0x3feeb851eb851eb8L    # 0.96

    add-double/2addr v0, p0

    return-wide v0
.end method

.method private static curveX(D)D
    .registers 6

    .line 49
    const-wide v0, 0x3fff5c28f5c28f5cL    # 1.96

    mul-double v0, v0, p0

    const-wide v2, -0x400147ae147ae148L    # -1.92

    add-double/2addr v0, v2

    mul-double v0, v0, p0

    const-wide v2, 0x3feeb851eb851eb8L    # 0.96

    add-double/2addr v0, v2

    mul-double v0, v0, p0

    return-wide v0
.end method

.method private static curveY(D)D
    .registers 6

    .line 53
    const-wide v0, 0x3fc47ae147ae1478L    # 0.15999999999999992

    mul-double v0, v0, p0

    const-wide v2, -0x400ae147ae147ae1L    # -1.32

    add-double/2addr v0, v2

    mul-double v0, v0, p0

    const-wide v2, 0x400147ae147ae148L    # 2.16

    add-double/2addr v0, v2

    mul-double v0, v0, p0

    return-wide v0
.end method

.method public static dialogAnimations(Landroid/content/Context;)I
    .registers 4

    .line 222
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "Animation.AppCompat.Dialog"

    invoke-virtual {v0, v2, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static duration(I)I
    .registers 2

    .line 97
    invoke-static {}, Lio/nekohasekai/sagernet/ui/AppMotion;->enabled()Z

    move-result v0

    if-nez v0, :cond_9

    const/16 p0, 0xc8

    return p0

    .line 98
    :cond_9
    const/16 v0, 0x15e

    if-le p0, v0, :cond_14

    const/16 v0, 0x2bc

    if-gt p0, v0, :cond_14

    const/16 p0, 0x140

    return p0

    .line 99
    :cond_14
    return p0
.end method

.method public static ease(F)F
    .registers 3

    .line 74
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    .line 75
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    return v0

    .line 76
    :cond_d
    float-to-double v0, p0

    invoke-static {v0, v1}, Lio/nekohasekai/sagernet/ui/AppMotion;->solve(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Lio/nekohasekai/sagernet/ui/AppMotion;->curveY(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public static enabled()Z
    .registers 1

    .line 86
    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return v0

    .line 87
    :catchall_5
    move-exception v0

    .line 88
    const/4 v0, 0x1

    return v0
.end method

.method public static interpolate(Landroid/view/ViewPropertyAnimator;Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    .registers 2

    .line 172
    sget-object p1, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    return-object p0
.end method

.method public static interpolate(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;)V
    .registers 4

    .line 176
    sget-object p1, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 177
    instance-of p1, p0, Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_1f

    .line 178
    check-cast p0, Landroid/animation/ValueAnimator;

    .line 179
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getRepeatCount()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1f

    .line 180
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/AppMotion;->duration(I)I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 183
    :cond_1f
    return-void
.end method

.method public static interpolate(Landroid/view/animation/Animation;Landroid/view/animation/Interpolator;)V
    .registers 4

    .line 186
    sget-object p1, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 187
    invoke-virtual {p0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/AppMotion;->duration(I)I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 188
    return-void
.end method

.method public static prepare(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
    .registers 3

    .line 197
    sget-object v0, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 198
    invoke-virtual {p0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v0

    long-to-int v1, v0

    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/AppMotion;->duration(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 199
    instance-of v0, p0, Landroid/view/animation/AnimationSet;

    if-eqz v0, :cond_31

    .line 200
    move-object v0, p0

    check-cast v0, Landroid/view/animation/AnimationSet;

    invoke-virtual {v0}, Landroid/view/animation/AnimationSet;->getAnimations()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/animation/Animation;

    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/AppMotion;->prepare(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;

    goto :goto_21

    .line 201
    :cond_31
    return-object p0
.end method

.method public static prepare(Landroid/animation/Animator;)V
    .registers 2

    .line 191
    sget-object v0, Lio/nekohasekai/sagernet/ui/AppMotion;->CURVE:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 192
    instance-of v0, p0, Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_23

    .line 193
    check-cast p0, Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    invoke-static {v0}, Lio/nekohasekai/sagernet/ui/AppMotion;->prepare(Landroid/animation/Animator;)V

    goto :goto_13

    .line 194
    :cond_23
    return-void
.end method

.method public static press(Landroid/view/View;Z)V
    .registers 7

    .line 147
    if-nez p0, :cond_3

    return-void

    .line 148
    :cond_3
    if-eqz p1, :cond_9

    const v0, 0x3f7851ec    # 0.97f

    goto :goto_b

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    .line 149
    :goto_b
    if-eqz p1, :cond_10

    invoke-static {p0}, Lio/nekohasekai/sagernet/ui/AppMotion;->tap(Landroid/view/View;)V

    .line 150
    :cond_10
    invoke-static {}, Lio/nekohasekai/sagernet/ui/AppMotion;->enabled()Z

    move-result p1

    if-nez p1, :cond_1d

    .line 151
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 152
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 153
    return-void

    .line 155
    :cond_1d
    sget-object p1, Lio/nekohasekai/sagernet/ui/AppMotion;->PRESS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroidx/dynamicanimation/animation/SpringAnimation;

    .line 156
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_43

    .line 157
    sget-object p1, Landroidx/dynamicanimation/animation/DynamicAnimation;->SCALE_X:Landroidx/dynamicanimation/animation/DynamicAnimation$ViewProperty;

    .line 158
    const/4 v3, 0x0

    invoke-static {p0, p1, v0, v3}, Lio/nekohasekai/sagernet/ui/AppMotion;->spring(Ljava/lang/Object;Landroidx/dynamicanimation/animation/FloatPropertyCompat;FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object p1

    sget-object v4, Landroidx/dynamicanimation/animation/DynamicAnimation;->SCALE_Y:Landroidx/dynamicanimation/animation/DynamicAnimation$ViewProperty;

    .line 159
    invoke-static {p0, v4, v0, v3}, Lio/nekohasekai/sagernet/ui/AppMotion;->spring(Ljava/lang/Object;Landroidx/dynamicanimation/animation/FloatPropertyCompat;FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Landroidx/dynamicanimation/animation/SpringAnimation;

    aput-object p1, v4, v2

    aput-object v3, v4, v1

    .line 161
    sget-object p1, Lio/nekohasekai/sagernet/ui/AppMotion;->PRESS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v4

    .line 163
    :cond_43
    aget-object p0, p1, v2

    invoke-virtual {p0, v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 164
    aget-object p0, p1, v1

    invoke-virtual {p0, v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 165
    return-void
.end method

.method public static reject(Landroid/view/View;)V
    .registers 2

    .line 119
    if-nez p0, :cond_3

    return-void

    .line 121
    :cond_3
    const/16 v0, 0x11

    :try_start_5
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 123
    goto :goto_a

    .line 122
    :catchall_9
    move-exception p0

    .line 124
    :goto_a
    return-void
.end method

.method public static settle(Landroid/widget/OverScroller;IIIII)V
    .registers 12

    .line 214
    invoke-static {p5}, Lio/nekohasekai/sagernet/ui/AppMotion;->settleDuration(I)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    .line 215
    return-void
.end method

.method public static settle(Landroid/widget/Scroller;IIIII)V
    .registers 12

    .line 218
    invoke-static {p5}, Lio/nekohasekai/sagernet/ui/AppMotion;->settleDuration(I)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 219
    return-void
.end method

.method public static settleDuration(I)I
    .registers 2

    .line 210
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static show(Landroid/app/Dialog;)V
    .registers 4

    .line 235
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 236
    if-eqz v0, :cond_29

    .line 239
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lio/nekohasekai/sagernet/ui/PopupBackdrop;->bind(Landroid/view/View;Landroid/content/Context;)V

    .line 240
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 241
    if-eqz v1, :cond_1e

    ushr-int/lit8 v1, v1, 0x18

    const/4 v2, 0x1

    if-ne v1, v2, :cond_29

    .line 242
    :cond_1e
    invoke-virtual {v0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lio/nekohasekai/sagernet/ui/AppMotion;->dialogAnimations(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 244
    :cond_29
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 245
    return-void
.end method

.method public static showMorph(Landroid/app/Dialog;)V
    .registers 3

    .line 227
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 228
    if-eqz v0, :cond_11

    .line 229
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lio/nekohasekai/sagernet/ui/PopupBackdrop;->bind(Landroid/view/View;Landroid/content/Context;)V

    .line 231
    :cond_11
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 232
    return-void
.end method

.method private static solve(D)D
    .registers 22

    .line 61
    nop

    .line 62
    const-wide/16 v0, 0x0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x0

    move-wide/from16 v5, p0

    move-wide v7, v0

    :goto_9
    const/16 v9, 0x8

    if-ge v4, v9, :cond_52

    .line 63
    invoke-static {v5, v6}, Lio/nekohasekai/sagernet/ui/AppMotion;->curveX(D)D

    move-result-wide v9

    sub-double v9, v9, p0

    .line 64
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide v13, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpg-double v15, v11, v13

    if-gez v15, :cond_21

    return-wide v5

    .line 65
    :cond_21
    cmpl-double v11, v9, v0

    if-lez v11, :cond_27

    move-wide v2, v5

    goto :goto_28

    :cond_27
    move-wide v7, v5

    .line 66
    :goto_28
    invoke-static {v5, v6}, Lio/nekohasekai/sagernet/ui/AppMotion;->curveDX(D)D

    move-result-wide v11

    .line 67
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    const-wide v15, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    cmpg-double v19, v13, v15

    if-gez v19, :cond_40

    add-double v5, v7, v2

    mul-double v5, v5, v17

    goto :goto_42

    :cond_40
    div-double/2addr v9, v11

    sub-double/2addr v5, v9

    .line 68
    :goto_42
    cmpl-double v9, v5, v7

    if-lez v9, :cond_4b

    cmpg-double v9, v5, v2

    if-gez v9, :cond_4b

    goto :goto_4f

    :cond_4b
    add-double v5, v7, v2

    mul-double v5, v5, v17

    .line 62
    :goto_4f
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 70
    :cond_52
    return-wide v5
.end method

.method public static spring(Ljava/lang/Object;Landroidx/dynamicanimation/animation/FloatPropertyCompat;FF)Landroidx/dynamicanimation/animation/SpringAnimation;
    .registers 5

    .line 134
    new-instance v0, Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-direct {v0, p0, p1, p2}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/FloatPropertyCompat;F)V

    .line 135
    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->getSpring()Landroidx/dynamicanimation/animation/SpringForce;

    move-result-object p0

    .line 136
    const p1, 0x3f59999a    # 0.85f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)Landroidx/dynamicanimation/animation/SpringForce;

    .line 137
    const/high16 p1, 0x43480000    # 200.0f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)Landroidx/dynamicanimation/animation/SpringForce;

    .line 138
    invoke-virtual {v0, p3}, Landroidx/dynamicanimation/animation/SpringAnimation;->setStartVelocity(F)Landroidx/dynamicanimation/animation/DynamicAnimation;

    .line 139
    const p0, 0x3b03126f    # 0.002f

    invoke-virtual {v0, p0}, Landroidx/dynamicanimation/animation/SpringAnimation;->setMinimumVisibleChange(F)Landroidx/dynamicanimation/animation/DynamicAnimation;

    .line 140
    return-object v0
.end method

.method public static start(Landroid/view/View;Landroid/view/animation/Animation;)V
    .registers 2

    .line 205
    invoke-static {p1}, Lio/nekohasekai/sagernet/ui/AppMotion;->prepare(Landroid/view/animation/Animation;)Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 206
    return-void
.end method

.method public static tap(Landroid/view/View;)V
    .registers 2

    .line 103
    if-nez p0, :cond_3

    return-void

    .line 105
    :cond_3
    const/4 v0, 0x3

    :try_start_4
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 107
    goto :goto_9

    .line 106
    :catchall_8
    move-exception p0

    .line 108
    :goto_9
    return-void
.end method
