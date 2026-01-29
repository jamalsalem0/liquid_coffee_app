import 'package:flutter/material.dart';
import 'package:liquidcoffee/features/details/presentation/widgets/smart_liquid_painter.dart';
import '../../../../core/theme/app_colors.dart';
import 'coffee_recipe_generator.dart';

class VisualSizePicker extends StatefulWidget {
  final String selectedSize;
  final Function(String) onSizeChanged;
  final String coffeeName;

  const VisualSizePicker({
    super.key,
    required this.selectedSize,
    required this.onSizeChanged,
    required this.coffeeName,
  });

  @override
  State<VisualSizePicker> createState() => _VisualSizePickerState();
}

class _VisualSizePickerState extends State<VisualSizePicker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _liquidAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _liquidAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant VisualSizePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedSize != widget.selectedSize) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _getTotalMl() {
    switch (widget.selectedSize) {
      case 'S':
        return 240;
      case 'M':
        return 350;
      case 'L':
        return 470;
      default:
        return 350;
    }
  }

  double _getCupScale() {
    switch (widget.selectedSize) {
      case 'S':
        return 0.85;
      case 'M':
        return 1.0;
      case 'L':
        return 1.15;
      default:
        return 1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = CoffeeRecipeGenerator.getIngredients(widget.coffeeName);

    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF141921),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutBack,
                height: 180 * _getCupScale(),
                width: 140 * _getCupScale(),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: SmartLiquidPainter(
                        ingredients: ingredients,
                        animationValue: _liquidAnimation.value,
                        totalMl: _getTotalMl(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          Container(
            width: 1,
            height: 100,
            color: Colors.white.withOpacity(0.1),
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),

          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ['S', 'M', 'L'].map((size) {
                bool isSelected = widget.selectedSize == size;
                return GestureDetector(
                  onTap: () => widget.onSizeChanged(size),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.grey.withOpacity(0.3),
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.4),
                                blurRadius: 10,
                              ),
                            ]
                          : [],
                    ),
                    child: Center(
                      child: Text(
                        size,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
