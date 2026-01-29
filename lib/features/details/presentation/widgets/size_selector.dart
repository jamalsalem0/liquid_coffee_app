import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SizeSelector extends StatelessWidget {
  final String selectedSize;
  final Function(String) onSizeChanged;

  const SizeSelector({
    super.key,
    required this.selectedSize,
    required this.onSizeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Size", style: AppTextStyles.titleMedium),
        const Gap(12),
        Row(
          children: [
            Expanded(child: _buildSizeButton('S')),
            const Gap(8),
            Expanded(child: _buildSizeButton('M')),
            const Gap(8),
            Expanded(child: _buildSizeButton('L')),
          ],
        ),
      ],
    );
  }

  Widget _buildSizeButton(String size) {
    final isSelected = selectedSize == size;
    return GestureDetector(
      onTap: () => onSizeChanged(size),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            size,
            style: AppTextStyles.buttonText.copyWith(
              color: isSelected
                  ? AppColors.background
                  : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
