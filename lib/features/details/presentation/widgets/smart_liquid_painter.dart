import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import '../../../home/presentation/widgets/coffee_recipe_generator.dart';

class SmartLiquidPainter extends CustomPainter {
  final List<CoffeeIngredient> ingredients;
  final double animationValue;
  final double totalMl;

  SmartLiquidPainter({
    required this.ingredients,
    required this.animationValue,
    required this.totalMl,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double width = size.width * 0.55;
    final double height = size.height;
    final double xOffset = size.width * 0.1;

    Path cupPath = Path();
    cupPath.moveTo(xOffset, 0);
    cupPath.lineTo(xOffset + width, 0);
    cupPath.lineTo(xOffset + width * 0.85, height - 10);

    cupPath.quadraticBezierTo(
      xOffset + width / 2,
      height + 5,
      xOffset + width * 0.15,
      height - 10,
    );

    cupPath.lineTo(xOffset, 0);
    cupPath.close();

    canvas.save();
    canvas.clipPath(cupPath);

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF21262E),
    );

    double currentY = height;

    for (var ingredient in ingredients) {
      double layerHeight = (height * ingredient.ratio) * animationValue;
      Rect layerRect = Rect.fromLTRB(
        0,
        currentY - layerHeight,
        size.width,
        currentY,
      );
      canvas.drawRect(layerRect, Paint()..color = ingredient.color);

      if (currentY < height) {
        Path divider = Path();
        divider.moveTo(0, currentY);
        divider.quadraticBezierTo(
          size.width / 2,
          currentY + 5,
          size.width,
          currentY,
        );
        canvas.drawPath(
          divider,
          Paint()
            ..color = Colors.black.withOpacity(0.1)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
      currentY -= layerHeight;
    }

    canvas.restore();

    final glassPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(cupPath, glassPaint);

    Path reflection = Path();
    reflection.moveTo(xOffset + 10, 20);
    reflection.lineTo(xOffset + 15, height - 20);
    canvas.drawPath(
      reflection,
      Paint()
        ..color = Colors.white.withOpacity(0.1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    if (animationValue > 0.8) {
      double labelY = height;

      for (var ingredient in ingredients) {
        double layerH = (height * ingredient.ratio);
        double centerY = labelY - (layerH / 2);

        double lineStartX = xOffset + width;
        double lineEndX = size.width * 0.75;

        canvas.drawLine(
          Offset(lineStartX, centerY),
          Offset(lineEndX, centerY),
          Paint()
            ..color = Colors.white.withOpacity(0.3)
            ..strokeWidth = 1,
        );

        canvas.drawCircle(
          Offset(lineStartX, centerY),
          2,
          Paint()..color = Colors.white.withOpacity(0.5),
        );

        int ml = (totalMl * ingredient.ratio).toInt();

        _drawText(
          canvas,
          "${ingredient.name}",
          "$ml ml",
          Offset(lineEndX + 8, centerY),
          ingredient.color == const Color(0xFFF5F5F0)
              ? Colors.white
              : ingredient.color,
        );

        labelY -= layerH;
      }
    }
  }

  void _drawText(
    Canvas canvas,
    String title,
    String value,
    Offset pos,
    Color color,
  ) {
    final titleSpan = TextSpan(
      text: title,
      style: TextStyle(
        color: Colors.grey[400],
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    );
    final titlePainter = TextPainter(
      text: titleSpan,
      textDirection: TextDirection.ltr,
    );
    titlePainter.layout();

    titlePainter.paint(canvas, Offset(pos.dx, pos.dy - 14));

    final valueSpan = TextSpan(
      text: value,
      style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
    );
    final valuePainter = TextPainter(
      text: valueSpan,
      textDirection: TextDirection.ltr,
    );
    valuePainter.layout();

    valuePainter.paint(canvas, Offset(pos.dx, pos.dy));
  }

  @override
  bool shouldRepaint(covariant SmartLiquidPainter oldDelegate) => true;
}
