/* Copyright (c) 2026 weilai090624-code. GPL-3.0-or-later; see LICENSE. */
package io.nekohasekai.sagernet.ui;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Dialog;
import android.content.Context;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.Interpolator;
import androidx.dynamicanimation.animation.DynamicAnimation;
import androidx.dynamicanimation.animation.FloatPropertyCompat;
import androidx.dynamicanimation.animation.SpringAnimation;
import androidx.dynamicanimation.animation.SpringForce;

/**
 * 全应用统一动效：Apple HIG 的流畅减速曲线 cubic-bezier(0.32, 0.72, 0, 1)，
 * 配合三档时长（按压 120ms / 回弹 240ms / 转场 320ms），并跟随系统「动画时长缩放」。
 */
public final class AppMotion {
    private AppMotion() {}

    /** 微交互下压 */
    public static final int PRESS_DOWN = 120;
    /** 微交互回弹 */
    public static final int PRESS_UP = 240;
    /** 弹层 / 抽屉 / 页面转场 */
    public static final int TRANSITION = 320;
    /** 关闭系统动画时的纯淡入 */
    public static final int REDUCED = 200;

    public static final Interpolator CURVE = new Curve();

    // cubic-bezier(0.32, 0.72, 0, 1) —— 苹果官方的流畅减速
    private static final double X1 = 0.32d, Y1 = 0.72d, X2 = 0.0d, Y2 = 1.0d;
    private static final double CX = 3d * X1;
    private static final double BX = 3d * (X2 - X1) - CX;
    private static final double AX = 1d - CX - BX;
    private static final double CY = 3d * Y1;
    private static final double BY = 3d * (Y2 - Y1) - CY;
    private static final double AY = 1d - CY - BY;

    private static double curveX(double t) {
        return ((AX * t + BX) * t + CX) * t;
    }

    private static double curveY(double t) {
        return ((AY * t + BY) * t + CY) * t;
    }

    private static double curveDX(double t) {
        return (3d * AX * t + 2d * BX) * t + CX;
    }

    private static double solve(double progress) {
        double low = 0d, high = 1d, t = progress;
        for (int i = 0; i < 8; i++) {
            double x = curveX(t) - progress;
            if (Math.abs(x) < 1e-7) return t;
            if (x > 0) high = t; else low = t;
            double slope = curveDX(t);
            double next = Math.abs(slope) < 1e-6 ? (low + high) * 0.5d : t - x / slope;
            t = next > low && next < high ? next : (low + high) * 0.5d;
        }
        return t;
    }

    public static float ease(float progress) {
        if (!(progress > 0)) return 0f;
        if (progress >= 1f) return 1f;
        return (float) curveY(solve(progress));
    }

    public static final class Curve implements Interpolator {
        @Override public float getInterpolation(float progress) { return ease(progress); }
    }

    /** 系统关了动画（Reduce Motion / 动画时长缩放 0）时返回 false。 */
    public static boolean enabled() {
        try {
            return ValueAnimator.areAnimatorsEnabled();
        } catch (Throwable ignored) {
            return true;
        }
    }

    /**
     * 时长收敛：超过 350ms 的转场压到 320ms（Material 默认的 420/450/540 都在这档），
     * 更长的（进度环这类循环动画）保持原速；系统关动画时统一 200ms 淡入。
     */
    public static int duration(int requested) {
        if (!enabled()) return REDUCED;
        if (requested > 350 && requested <= 700) return TRANSITION;
        return requested;
    }

    public static void tap(View view) {
        if (view == null) return;
        try {
            view.performHapticFeedback(android.view.HapticFeedbackConstants.KEYBOARD_TAP);
        } catch (Throwable ignored) {
        }
    }

    public static void confirm(View view) {
        if (view == null) return;
        try {
            view.performHapticFeedback(android.view.HapticFeedbackConstants.CONFIRM);
        } catch (Throwable ignored) {
        }
    }

    public static void reject(View view) {
        if (view == null) return;
        try {
            view.performHapticFeedback(android.view.HapticFeedbackConstants.REJECT);
        } catch (Throwable ignored) {
        }
    }

    /**
     * 弹簧参数：damping 0.85 / stiffness 200，约等于 HIG 的 spring(response: 0.35)。
     * 弹簧是「可打断」的关键——改目标时会把当前速度带过去，而不是从零重新来一段缓动。
     */
    public static final float SPRING_DAMPING = 0.85f;
    public static final float SPRING_STIFFNESS = 200f;

    public static SpringAnimation spring(Object holder, FloatPropertyCompat property, float target, float startVelocity) {
        SpringAnimation animation = new SpringAnimation(holder, property, target);
        SpringForce force = animation.getSpring();
        force.setDampingRatio(SPRING_DAMPING);
        force.setStiffness(SPRING_STIFFNESS);
        animation.setStartVelocity(startVelocity);
        animation.setMinimumVisibleChange(androidx.dynamicanimation.animation.DynamicAnimation.MIN_VISIBLE_CHANGE_SCALE);
        return animation;
    }

    private static final java.util.WeakHashMap<View, SpringAnimation[]> PRESS = new java.util.WeakHashMap<>();

    /** 列表行按下 / 松开：弹簧驱动，连点或中途反手都从当前缩放和速度接着走。 */
    public static void press(View view, boolean down) {
        if (view == null) return;
        float target = down ? 0.97f : 1f;
        if (down) tap(view);
        if (!enabled()) {
            view.setScaleX(target);
            view.setScaleY(target);
            return;
        }
        SpringAnimation[] pair = PRESS.get(view);
        if (pair == null) {
            pair = new SpringAnimation[]{
                spring(view, DynamicAnimation.SCALE_X, target, 0f),
                spring(view, DynamicAnimation.SCALE_Y, target, 0f)
            };
            PRESS.put(view, pair);
        }
        pair[0].animateToFinalPosition(target);
        pair[1].animateToFinalPosition(target);
    }

    public static ViewPropertyAnimator animate(View view) {
        return view.animate().setInterpolator(CURVE);
    }

    public static ViewPropertyAnimator interpolate(ViewPropertyAnimator animator, TimeInterpolator ignored) {
        return animator.setInterpolator(CURVE);
    }

    public static void interpolate(Animator animator, TimeInterpolator ignored) {
        animator.setInterpolator(CURVE);
        if (animator instanceof ValueAnimator) {
            ValueAnimator valueAnimator = (ValueAnimator) animator;
            if (valueAnimator.getRepeatCount() != ValueAnimator.INFINITE) {
                valueAnimator.setDuration(duration((int) valueAnimator.getDuration()));
            }
        }
    }

    public static void interpolate(Animation animation, Interpolator ignored) {
        animation.setInterpolator(CURVE);
        animation.setDuration(duration((int) animation.getDuration()));
    }

    public static void prepare(Animator animator) {
        animator.setInterpolator(CURVE);
        if (animator instanceof AnimatorSet)
            for (Animator child : ((AnimatorSet) animator).getChildAnimations()) prepare(child);
    }

    public static Animation prepare(Animation animation) {
        animation.setInterpolator(CURVE);
        animation.setDuration(duration((int) animation.getDuration()));
        if (animation instanceof AnimationSet)
            for (Animation child : ((AnimationSet) animation).getAnimations()) prepare(child);
        return animation;
    }

    public static void start(View view, Animation animation) {
        view.startAnimation(prepare(animation));
    }

    /** 滚动惯性保持系统自然衰减，不再人为拉长。 */
    public static int settleDuration(int duration) {
        return Math.max(0, duration);
    }

    public static void settle(android.widget.OverScroller scroller, int x, int y, int dx, int dy, int duration) {
        scroller.startScroll(x, y, dx, dy, settleDuration(duration));
    }

    public static void settle(android.widget.Scroller scroller, int x, int y, int dx, int dy, int duration) {
        scroller.startScroll(x, y, dx, dy, settleDuration(duration));
    }

    public static int dialogAnimations(Context context) {
        return context.getResources().getIdentifier("Animation.AppCompat.Dialog", "style", context.getPackageName());
    }

    /** 弹层：只绑材质背景再显示，不动 windowAnimations（SpeedTestCard 等在用）。 */
    public static void showMorph(Dialog dialog) {
        Window window = dialog.getWindow();
        if (window != null) {
            PopupBackdrop.bind(window.getDecorView(), dialog.getContext());
        }
        dialog.show();
    }

    public static void show(Dialog dialog) {
        Window window = dialog.getWindow();
        if (window != null) {
            // Legacy dialogs with three footer actions can bypass UiComponents.surface.
            // Bind the window itself so those dialogs get the same attach/detach blur.
            PopupBackdrop.bind(window.getDecorView(), dialog.getContext());
            int animations = window.getAttributes().windowAnimations;
            if (animations == 0 || (animations >>> 24) == 1)
                window.setWindowAnimations(dialogAnimations(window.getContext()));
        }
        dialog.show();
    }
}
