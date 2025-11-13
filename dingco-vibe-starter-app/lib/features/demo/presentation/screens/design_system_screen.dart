import 'package:flutter/material.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/forms/vibe_text_field.dart';

/// 디자인 시스템 데모 화면
class DesignSystemScreen extends StatelessWidget {
  const DesignSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('디자인 시스템'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VibeCard(
              style: VibeCardStyle.gradient,
              gradient: VibeColors.primaryGradient,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.palette_rounded,
                    color: VibeColors.white,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '디자인 시스템',
                    style: VibeTextStyles.titleLarge.copyWith(
                      color: VibeColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Material Design 3 기반의 통합 디자인 시스템',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // 색상 팩레트
            _buildSection(
              '색상 팩레트',
              _buildColorPalette(),
            ),
            const SizedBox(height: 24),
            
            // 타이포그래피
            _buildSection(
              '타이포그래피',
              _buildTypography(),
            ),
            const SizedBox(height: 24),
            
            // 버튼 스타일
            _buildSection(
              '버튼 스타일',
              _buildButtons(),
            ),
            const SizedBox(height: 24),
            
            // 카드 스타일
            _buildSection(
              '카드 스타일',
              _buildCards(),
            ),
            const SizedBox(height: 24),
            
            // 입력 필드
            _buildSection(
              '입력 필드',
              _buildInputFields(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: VibeTextStyles.titleLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }
  
  Widget _buildColorPalette() {
    final colors = [
      {'name': 'Primary', 'color': VibeColors.primary},
      {'name': 'Secondary', 'color': VibeColors.secondary},
      {'name': 'Accent', 'color': VibeColors.accent},
      {'name': 'Success', 'color': VibeColors.success},
      {'name': 'Warning', 'color': VibeColors.warning},
      {'name': 'Error', 'color': VibeColors.error},
    ];
    
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: colors.map((colorData) {
        return Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: colorData['color'] as Color,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: (colorData['color'] as Color).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              colorData['name'] as String,
              style: VibeTextStyles.bodySmall,
            ),
          ],
        );
      }).toList(),
    );
  }
  
  Widget _buildTypography() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTypographyItem('Display Large', VibeTextStyles.displayLarge),
        _buildTypographyItem('Headline Large', VibeTextStyles.headlineLarge),
        _buildTypographyItem('Title Large', VibeTextStyles.titleLarge),
        _buildTypographyItem('Body Large', VibeTextStyles.bodyLarge),
        _buildTypographyItem('Body Medium', VibeTextStyles.bodyMedium),
        _buildTypographyItem('Body Small', VibeTextStyles.bodySmall),
        _buildTypographyItem('Label Large', VibeTextStyles.labelLarge),
      ],
    );
  }
  
  Widget _buildTypographyItem(String name, TextStyle style) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: VibeTextStyles.labelMedium.copyWith(
              color: VibeColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '샘플 텍스트',
            style: style,
          ),
        ],
      ),
    );
  }
  
  Widget _buildButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: VibeButton(
                text: 'Primary',
                style: VibeButtonStyle.primary,
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: VibeButton(
                text: 'Secondary',
                style: VibeButtonStyle.secondary,
                onPressed: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: VibeButton(
                text: 'Accent',
                style: VibeButtonStyle.accent,
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: VibeButton(
                text: 'Outline',
                style: VibeButtonStyle.outline,
                onPressed: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: VibeButton(
                text: 'Ghost',
                style: VibeButtonStyle.ghost,
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: VibeButton(
                text: 'Text',
                style: VibeButtonStyle.text,
                onPressed: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        VibeButton(
          text: 'Icon Button',
          icon: Icons.favorite,
          onPressed: () {},
        ),
      ],
    );
  }
  
  Widget _buildCards() {
    return Column(
      children: [
        VibeCard(
          style: VibeCardStyle.elevated,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Elevated Card',
              style: VibeTextStyles.bodyMedium,
            ),
          ),
        ),
        const SizedBox(height: 12),
        VibeCard(
          style: VibeCardStyle.outlined,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Outlined Card',
              style: VibeTextStyles.bodyMedium,
            ),
          ),
        ),
        const SizedBox(height: 12),
        VibeCard(
          style: VibeCardStyle.gradient,
          gradient: LinearGradient(
            colors: [
              VibeColors.primary,
              VibeColors.primary.withValues(alpha: 0.7),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Gradient Card',
              style: VibeTextStyles.bodyMedium.copyWith(
                color: VibeColors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildInputFields() {
    return Column(
      children: [
        const VibeTextField(
          label: '이름',
          hintText: '이름을 입력하세요',
          prefixIcon: Icons.person,
        ),
        const SizedBox(height: 16),
        const VibeTextField(
          label: '이메일',
          hintText: '이메일을 입력하세요',
          prefixIcon: Icons.email,
        ),
        const SizedBox(height: 16),
        const VibeTextField(
          label: '비밀번호',
          hintText: '비밀번호를 입력하세요',
          prefixIcon: Icons.lock,
          obscureText: true,
        ),
      ],
    );
  }
}