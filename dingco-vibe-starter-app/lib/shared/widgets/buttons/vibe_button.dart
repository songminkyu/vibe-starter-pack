import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/vibe_colors.dart';
import '../../../core/theme/vibe_text_styles.dart';

enum VibeButtonStyle {
  primary,
  secondary,
  accent,
  ghost,
  outline,
  text,
}

enum VibeButtonSize {
  small,
  medium,
  large,
}

/// 바이브코딩 스타일 버튼
/// 
/// 다양한 스타일과 크기를 지원하는 애니메이션 버튼
class VibeButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final VibeButtonStyle style;
  final VibeButtonSize size;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;
  final double? width;

  const VibeButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = VibeButtonStyle.primary,
    this.size = VibeButtonSize.medium,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
    this.width,
  });

  @override
  State<VibeButton> createState() => _VibeButtonState();
}

class _VibeButtonState extends State<VibeButton> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null || widget.isLoading;
    
    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => _handleTapDown(),
      onTapUp: isDisabled ? null : (_) => _handleTapUp(),
      onTapCancel: isDisabled ? null : _handleTapCancel,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: widget.fullWidth ? double.infinity : widget.width,
          height: _getHeight(),
          decoration: BoxDecoration(
            gradient: _getGradient(),
            color: _getBackgroundColor(),
            borderRadius: BorderRadius.circular(_getBorderRadius()),
            border: _getBorder(),
            boxShadow: _getBoxShadow(),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isDisabled ? null : widget.onPressed,
              borderRadius: BorderRadius.circular(_getBorderRadius()),
              child: Padding(
                padding: _getPadding(),
                child: Center(
                  child: widget.isLoading
                      ? _buildLoadingIndicator()
                      : _buildContent(),
                ),
              ),
            ),
          ),
        ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0),
      ),
    );
  }

  Widget _buildContent() {
    if (widget.icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            widget.icon,
            size: _getIconSize(),
            color: _getTextColor(),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              widget.text,
              style: _getTextStyle(),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      );
    }

    return Text(
      widget.text,
      style: _getTextStyle(),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: _getIconSize(),
      height: _getIconSize(),
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(_getTextColor()),
      ),
    );
  }

  void _handleTapDown() {
    setState(() {
      _isPressed = true;
    });
    _animationController.forward();
  }

  void _handleTapUp() {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  double _getHeight() {
    switch (widget.size) {
      case VibeButtonSize.small:
        return 36;
      case VibeButtonSize.medium:
        return 48;
      case VibeButtonSize.large:
        return 56;
    }
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case VibeButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case VibeButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case VibeButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  double _getBorderRadius() {
    switch (widget.size) {
      case VibeButtonSize.small:
        return 8;
      case VibeButtonSize.medium:
        return 12;
      case VibeButtonSize.large:
        return 16;
    }
  }

  double _getIconSize() {
    switch (widget.size) {
      case VibeButtonSize.small:
        return 16;
      case VibeButtonSize.medium:
        return 20;
      case VibeButtonSize.large:
        return 24;
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = switch (widget.size) {
      VibeButtonSize.small => VibeTextStyles.buttonSmall,
      VibeButtonSize.medium => VibeTextStyles.buttonMedium,
      VibeButtonSize.large => VibeTextStyles.buttonLarge,
    };

    return baseStyle.copyWith(color: _getTextColor());
  }

  Color _getTextColor() {
    if (widget.onPressed == null && !widget.isLoading) {
      return VibeColors.grey400;
    }

    switch (widget.style) {
      case VibeButtonStyle.primary:
      case VibeButtonStyle.secondary:
      case VibeButtonStyle.accent:
        return VibeColors.white;
      case VibeButtonStyle.ghost:
      case VibeButtonStyle.outline:
      case VibeButtonStyle.text:
        return VibeColors.primary;
    }
  }

  Gradient? _getGradient() {
    if (widget.onPressed == null && !widget.isLoading) {
      return null;
    }

    switch (widget.style) {
      case VibeButtonStyle.primary:
        return VibeColors.primaryGradient;
      case VibeButtonStyle.secondary:
        return VibeColors.secondaryGradient;
      case VibeButtonStyle.accent:
        return VibeColors.accentGradient;
      case VibeButtonStyle.ghost:
      case VibeButtonStyle.outline:
      case VibeButtonStyle.text:
        return null;
    }
  }

  Color? _getBackgroundColor() {
    if (widget.onPressed == null && !widget.isLoading) {
      return VibeColors.grey200;
    }

    switch (widget.style) {
      case VibeButtonStyle.ghost:
      case VibeButtonStyle.text:
        return Colors.transparent;
      case VibeButtonStyle.outline:
        return VibeColors.white;
      default:
        return null;
    }
  }

  Border? _getBorder() {
    if (widget.style == VibeButtonStyle.outline) {
      return Border.all(
        color: widget.onPressed == null ? VibeColors.grey300 : VibeColors.primary,
        width: 2,
      );
    }
    return null;
  }

  List<BoxShadow>? _getBoxShadow() {
    if (widget.onPressed == null || 
        widget.isLoading || 
        widget.style == VibeButtonStyle.ghost ||
        widget.style == VibeButtonStyle.outline ||
        widget.style == VibeButtonStyle.text) {
      return null;
    }

    return [
      BoxShadow(
        color: _getShadowColor(),
        offset: const Offset(0, 4),
        blurRadius: 12,
        spreadRadius: 0,
      ),
    ];
  }

  Color _getShadowColor() {
    switch (widget.style) {
      case VibeButtonStyle.primary:
        return VibeColors.primary.withValues(alpha: 0.3);
      case VibeButtonStyle.secondary:
        return VibeColors.secondary.withValues(alpha: 0.3);
      case VibeButtonStyle.accent:
        return VibeColors.accent.withValues(alpha: 0.3);
      default:
        return Colors.transparent;
    }
  }
}