import 'package:flutter/material.dart';
import '../../../core/theme/vibe_colors.dart';
import '../../../core/theme/vibe_text_styles.dart';
import '../buttons/vibe_button.dart';

/// 커스텀 다이얼로그
class VibeDialog {
  VibeDialog._();

  /// 에러 다이얼로그 표시
  static Future<void> showError({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: VibeColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                color: VibeColors.error,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: VibeTextStyles.titleMedium,
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: VibeTextStyles.bodyMedium.copyWith(
            color: VibeColors.textSecondary,
          ),
        ),
        actions: [
          VibeButton(
            text: buttonText ?? '확인',
            onPressed: () => Navigator.of(context).pop(),
            fullWidth: true,
          ),
        ],
      ),
    );
  }

  /// 확인 다이얼로그 표시
  static Future<bool> showConfirm({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: (isDangerous ? VibeColors.error : VibeColors.primary)
                    .withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isDangerous
                    ? Icons.warning_amber_rounded
                    : Icons.help_outline_rounded,
                color: isDangerous ? VibeColors.error : VibeColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: VibeTextStyles.titleMedium,
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: VibeTextStyles.bodyMedium.copyWith(
            color: VibeColors.textSecondary,
          ),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: VibeButton(
                  text: cancelText ?? '취소',
                  style: VibeButtonStyle.outline,
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: VibeButton(
                  text: confirmText ?? '확인',
                  style: isDangerous
                      ? VibeButtonStyle.primary
                      : VibeButtonStyle.primary,
                  onPressed: () => Navigator.of(context).pop(true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
    
    return result ?? false;
  }

  /// 성공 다이얼로그 표시
  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: VibeColors.success.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_outline_rounded,
                color: VibeColors.success,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: VibeTextStyles.titleMedium,
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: VibeTextStyles.bodyMedium.copyWith(
            color: VibeColors.textSecondary,
          ),
        ),
        actions: [
          VibeButton(
            text: buttonText ?? '확인',
            onPressed: () => Navigator.of(context).pop(),
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}