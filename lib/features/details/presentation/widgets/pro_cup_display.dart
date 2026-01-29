import 'package:flutter/material.dart';
import '../../../home/presentation/widgets/coffee_composition_painter.dart';

class ProCupDisplay extends StatefulWidget {
  final String selectedSize;

  const ProCupDisplay({super.key, required this.selectedSize});

  @override
  State<ProCupDisplay> createState() => _ProCupDisplayState();
}

class _ProCupDisplayState extends State<ProCupDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void didUpdateWidget(covariant ProCupDisplay oldWidget) {
    if (oldWidget.selectedSize != widget.selectedSize) {
      _controller.reset();
      _controller.forward();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<CoffeeIngredient> _getIngredients() {
    const espressoColor = Color(0xFF3F2012);
    const milkColor = Color(0xFFF3E5AB);
    const foamColor = Color(0xFFFFF8E7);

    return [
      CoffeeIngredient("Espresso", espressoColor, 0.25),
      CoffeeIngredient("Milk", milkColor, 0.55),
      CoffeeIngredient("Foam", foamColor, 0.20),
    ];
  }

  double _getTotalVolume() {
    switch (widget.selectedSize) {
      case 'S':
        return 250;
      case 'M':
        return 350;
      case 'L':
        return 500;
      default:
        return 350;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: 160,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: CoffeeCompositionPainter(
              animationValue: CurvedAnimation(
                parent: _controller,
                curve: Curves.easeOutQuart,
              ).value,
              ingredients: _getIngredients(),
              totalVolume: _getTotalVolume(),
            ),
          );
        },
      ),
    );
  }
}
