import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/vibe_colors.dart';

enum VibeCardStyle {
  flat,
  elevated,
  outlined,
  glass,
  gradient,
  neon,
}

enum VibePadding {
  none,
  small,
  medium,
  large,
}

/// 바이브코딩 스타일 카드
/// 
/// 다양한 스타일을 지원하는 애니메이션 카드 위젯
class VibeCard extends StatelessWidget {
  final Widget child;
  final VibeCardStyle style;
  final VibePadding padding;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Gradient? gradient;
  final double borderRadius;
  final bool animate;

  const VibeCard({
    super.key,
    required this.child,
    this.style = VibeCardStyle.elevated,
    this.padding = VibePadding.medium,
    this.onTap,
    this.width,
    this.height,
    this.backgroundColor,
    this.gradient,
    this.borderRadius = 16,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget card = Container(
      width: width,
      height: height,
      decoration: _getDecoration(context),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: _getPadding(),
            child: child,
          ),
        ),
      ),
    );

    if (animate) {
      card = card
          .animate()
          .fadeIn(duration: 300.ms)
          .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1));
    }

    return card;
  }

  EdgeInsets _getPadding() {
    switch (padding) {
      case VibePadding.none:
        return EdgeInsets.zero;
      case VibePadding.small:
        return const EdgeInsets.all(12);
      case VibePadding.medium:
        return const EdgeInsets.all(16);
      case VibePadding.large:
        return const EdgeInsets.all(24);
    }
  }

  BoxDecoration _getDecoration(BuildContext context) {
    switch (style) {
      case VibeCardStyle.flat:
        return BoxDecoration(
          color: backgroundColor ?? VibeColors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: VibeColors.grey200, width: 1),
        );

      case VibeCardStyle.elevated:
        return BoxDecoration(
          color: backgroundColor ?? VibeColors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: VibeColors.shadowLight,
              offset: const Offset(0, 4),
              blurRadius: 12,
              spreadRadius: 0,
            ),
          ],
        );

      case VibeCardStyle.outlined:
        return BoxDecoration(
          color: backgroundColor ?? VibeColors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: VibeColors.primary, width: 1.5),
        );

      case VibeCardStyle.glass:
        return BoxDecoration(
          color: (backgroundColor ?? VibeColors.white).withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: VibeColors.white.withValues(alpha: 0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: VibeColors.shadowLight,
              offset: const Offset(0, 8),
              blurRadius: 24,
              spreadRadius: 0,
            ),
          ],
        );

      case VibeCardStyle.gradient:
        return BoxDecoration(
          gradient: gradient ?? VibeColors.primaryGradient,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: (gradient != null
                      ? gradient!.colors.first
                      : VibeColors.primary)
                  .withValues(alpha: 0.3),
              offset: const Offset(0, 8),
              blurRadius: 24,
              spreadRadius: 0,
            ),
          ],
        );

      case VibeCardStyle.neon:
        final neonColor = backgroundColor ?? VibeColors.primary;
        return BoxDecoration(
          color: VibeColors.grey900,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: neonColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: neonColor.withValues(alpha: 0.5),
              blurRadius: 20,
              spreadRadius: 2,
            ),
            BoxShadow(
              color: neonColor.withValues(alpha: 0.3),
              blurRadius: 40,
              spreadRadius: 5,
            ),
          ],
        );
    }
  }
}

/// 글래스모피즘 스타일 카드
class VibeGlassCard extends StatelessWidget {
  final Widget child;
  final VibePadding padding;
  final double blur;
  final Color? tintColor;
  final double borderRadius;

  const VibeGlassCard({
    super.key,
    required this.child,
    this.padding = VibePadding.medium,
    this.blur = 10,
    this.tintColor,
    this.borderRadius = 16,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ColorFilter.mode(
          (tintColor ?? VibeColors.white).withValues(alpha: 0.1),
          BlendMode.srcOver,
        ),
        child: VibeCard(
          style: VibeCardStyle.glass,
          padding: padding,
          borderRadius: borderRadius,
          backgroundColor: tintColor,
          child: child,
        ),
      ),
    );
  }
}

/// 네온 효과 카드
class VibeNeonCard extends StatefulWidget {
  final Widget child;
  final VibePadding padding;
  final Color neonColor;
  final bool pulse;
  final double borderRadius;

  const VibeNeonCard({
    super.key,
    required this.child,
    this.padding = VibePadding.medium,
    this.neonColor = VibeColors.primary,
    this.pulse = true,
    this.borderRadius = 16,
  });

  @override
  State<VibeNeonCard> createState() => _VibeNeonCardState();
}

class _VibeNeonCardState extends State<VibeNeonCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    if (widget.pulse) {
      _controller = AnimationController(
        duration: const Duration(seconds: 2),
        vsync: this,
      )..repeat(reverse: true);

      _animation = Tween<double>(
        begin: 0.5,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ));
    }
  }

  @override
  void dispose() {
    if (widget.pulse) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.pulse) {
      return VibeCard(
        style: VibeCardStyle.neon,
        padding: widget.padding,
        backgroundColor: widget.neonColor,
        borderRadius: widget.borderRadius,
        child: widget.child,
      );
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            color: VibeColors.grey900,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(color: widget.neonColor, width: 2),
            boxShadow: [
              BoxShadow(
                color: widget.neonColor.withValues(alpha: 0.5 * _animation.value),
                blurRadius: 20,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: widget.neonColor.withValues(alpha: 0.3 * _animation.value),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Padding(
                padding: _getPadding(),
                child: widget.child,
              ),
            ),
          ),
        );
      },
    );
  }

  EdgeInsets _getPadding() {
    switch (widget.padding) {
      case VibePadding.none:
        return EdgeInsets.zero;
      case VibePadding.small:
        return const EdgeInsets.all(12);
      case VibePadding.medium:
        return const EdgeInsets.all(16);
      case VibePadding.large:
        return const EdgeInsets.all(24);
    }
  }
}

/// 그라데이션 카드
class VibeGradientCard extends StatelessWidget {
  final Widget child;
  final VibePadding padding;
  final Gradient gradient;
  final double borderRadius;
  final double elevation;

  const VibeGradientCard({
    super.key,
    required this.child,
    this.padding = VibePadding.medium,
    this.gradient = VibeColors.primaryGradient,
    this.borderRadius = 16,
    this.elevation = 8,
  });

  @override
  Widget build(BuildContext context) {
    return VibeCard(
      style: VibeCardStyle.gradient,
      padding: padding,
      gradient: gradient,
      borderRadius: borderRadius,
      child: child,
    );
  }
}