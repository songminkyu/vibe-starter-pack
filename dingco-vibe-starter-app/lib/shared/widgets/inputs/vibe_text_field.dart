import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/vibe_colors.dart';
import '../../../core/theme/vibe_text_styles.dart';

/// 바이브코딩 텍스트 필드
/// 
/// 아름답고 사용하기 쉬운 입력 필드
class VibeTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final int? maxLines;
  final int? maxLength;
  final bool enabled;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final bool autofocus;

  const VibeTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.onEditingComplete,
    this.onSubmitted,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.prefixIcon,
    this.suffixIcon,
    this.inputFormatters,
    this.focusNode,
    this.autofocus = false,
  });

  @override
  State<VibeTextField> createState() => _VibeTextFieldState();
}

class _VibeTextFieldState extends State<VibeTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChanged);
    _errorText = widget.errorText;
  }

  @override
  void didUpdateWidget(VibeTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorText != oldWidget.errorText) {
      setState(() {
        _errorText = widget.errorText;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChanged() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasError = _errorText != null && _errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: VibeTextStyles.labelLarge.copyWith(
              color: hasError
                  ? VibeColors.error
                  : _isFocused
                      ? VibeColors.primary
                      : VibeColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: widget.enabled
                ? (_isFocused ? VibeColors.white : VibeColors.grey100)
                : VibeColors.grey200,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasError
                  ? VibeColors.error
                  : _isFocused
                      ? VibeColors.primary
                      : Colors.transparent,
              width: _isFocused ? 2 : 1,
            ),
            boxShadow: _isFocused
                ? [
                    BoxShadow(
                      color: (hasError ? VibeColors.error : VibeColors.primary)
                          .withValues(alpha:0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            onChanged: widget.onChanged,
            onEditingComplete: widget.onEditingComplete,
            onFieldSubmitted: widget.onSubmitted,
            validator: (value) {
              if (widget.validator != null) {
                final error = widget.validator!(value);
                if (error != null) {
                  setState(() {
                    _errorText = error;
                  });
                  return '';
                }
              }
              setState(() {
                _errorText = null;
              });
              return null;
            },
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            obscureText: widget.obscureText,
            maxLines: widget.obscureText ? 1 : widget.maxLines,
            maxLength: widget.maxLength,
            enabled: widget.enabled,
            autofocus: widget.autofocus,
            inputFormatters: widget.inputFormatters,
            style: VibeTextStyles.bodyLarge,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: VibeTextStyles.bodyLarge.copyWith(
                color: VibeColors.textTertiary,
              ),
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.suffixIcon,
              counterText: '',
              errorStyle: const TextStyle(height: 0, fontSize: 0),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
            ),
          ),
        ).animate().fadeIn(duration: 300.ms),
        if (hasError) ...[
          const SizedBox(height: 8),
          Text(
            _errorText!,
            style: VibeTextStyles.caption.copyWith(
              color: VibeColors.error,
            ),
          ).animate().fadeIn(duration: 200.ms).slideY(begin: -0.2, end: 0),
        ],
      ],
    );
  }
}

/// 바이브코딩 입력 검증 도구
class VibeValidators {
  VibeValidators._();

  /// 이메일 검증
  static FormFieldValidator<String> email = (value) {
    if (value == null || value.isEmpty) {
      return '이메일을 입력해주세요';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return '올바른 이메일 형식이 아닙니다';
    }
    return null;
  };

  /// 비밀번호 검증
  static FormFieldValidator<String> password = (value) {
    if (value == null || value.isEmpty) {
      return '비밀번호를 입력해주세요';
    }
    if (value.length < 8) {
      return '비밀번호는 8자 이상이어야 합니다';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) {
      return '비밀번호에는 영문자가 포함되어야 합니다';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return '비밀번호에는 숫자가 포함되어야 합니다';
    }
    return null;
  };

  /// 휴대폰 번호 검증
  static FormFieldValidator<String> phone = (value) {
    if (value == null || value.isEmpty) {
      return '휴대폰 번호를 입력해주세요';
    }
    final phoneRegex = RegExp(r'^01[0-9]-?[0-9]{3,4}-?[0-9]{4}$');
    final cleanValue = value.replaceAll('-', '');
    if (!phoneRegex.hasMatch(value) && cleanValue.length != 11) {
      return '올바른 휴대폰 번호 형식이 아닙니다';
    }
    return null;
  };

  /// 필수 입력 검증
  static FormFieldValidator<String> required(String fieldName) {
    return (value) {
      if (value == null || value.isEmpty) {
        return '$fieldName을(를) 입력해주세요';
      }
      return null;
    };
  }

  /// 최소 길이 검증
  static FormFieldValidator<String> minLength(int length, String fieldName) {
    return (value) {
      if (value == null || value.isEmpty) {
        return '$fieldName을(를) 입력해주세요';
      }
      if (value.length < length) {
        return '$fieldName은(는) $length자 이상이어야 합니다';
      }
      return null;
    };
  }

  /// 최대 길이 검증
  static FormFieldValidator<String> maxLength(int length, String fieldName) {
    return (value) {
      if (value != null && value.length > length) {
        return '$fieldName은(는) $length자 이하여야 합니다';
      }
      return null;
    };
  }

  /// 숫자만 입력 검증
  static FormFieldValidator<String> numeric = (value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return '숫자만 입력 가능합니다';
    }
    return null;
  };

  /// URL 검증
  static FormFieldValidator<String> url = (value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final urlRegex = RegExp(
      r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
    );
    if (!urlRegex.hasMatch(value)) {
      return '올바른 URL 형식이 아닙니다';
    }
    return null;
  };

  /// 여러 검증 규칙 결합
  static FormFieldValidator<String> combine(
    List<FormFieldValidator<String>> validators,
  ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) {
          return error;
        }
      }
      return null;
    };
  }
}