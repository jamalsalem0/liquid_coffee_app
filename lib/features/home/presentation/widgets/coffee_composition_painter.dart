import 'package:flutter/material.dart';

class CoffeeIngredient {
  final String name;
  final Color color;
  final double percentage;

  CoffeeIngredient(this.name, this.color, this.percentage);
}

class CoffeeCompositionPainter extends CustomPainter {
  final double animationValue;
  final List<CoffeeIngredient> ingredients;
  final double totalVolume;

  CoffeeCompositionPainter({
    required this.animationValue,
    required this.ingredients,
    required this.totalVolume,
  });

  @override
  void paint(Canvas canvas, Size size) {
    Path cupPath = Path();
    double topWidth = size.width * 0.7;
    double bottomWidth = topWidth * 0.7;
    double height = size.height;
    double xOffset = (size.width - topWidth) / 2;

    cupPath.moveTo(xOffset, 0);
    cupPath.lineTo(xOffset + topWidth, 0);
    cupPath.lineTo(
      xOffset + topWidth - ((topWidth - bottomWidth) / 2),
      height - 15,
    );

    cupPath.quadraticBezierTo(
      size.width / 2,
      height,
      xOffset + ((topWidth - bottomWidth) / 2),
      height - 15,
    );

    cupPath.lineTo(xOffset, 0);
    cupPath.close();

    canvas.save();
    canvas.clipPath(cupPath);

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF2C3038).withOpacity(0.5),
    );

    double currentHeight = height;

    for (var ingredient in ingredients) {
      double layerHeight = (height * ingredient.percentage) * animationValue;

      Rect layerRect = Rect.fromLTRB(
        0,
        currentHeight - layerHeight,
        size.width,
        currentHeight,
      );

      final paint = Paint()
        ..color = ingredient.color
        ..style = PaintingStyle.fill;

      canvas.drawRect(layerRect, paint);

      currentHeight -= layerHeight;
    }

    canvas.restore();

    final borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(cupPath, borderPaint);

    Path highlight = Path();
    highlight.moveTo(xOffset + 10, 10);
    highlight.lineTo(xOffset + 10, height - 20);
    canvas.drawPath(
      highlight,
      Paint()
        ..color = Colors.white.withOpacity(0.1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );

    if (animationValue > 0.6) {
      double labelY = height;

      for (var ingredient in ingredients) {
        double layerH = (height * ingredient.percentage);
        double centerY = labelY - (layerH / 2);

        final linePaint = Paint()
          ..color = Colors.white.withOpacity(0.5 * animationValue)
          ..strokeWidth = 1;

        double cupRightEdgeX =
            xOffset +
            topWidth -
            ((labelY / height) * ((topWidth - bottomWidth) / 2));

        canvas.drawLine(
          Offset(cupRightEdgeX, centerY),
          Offset(size.width - 5, centerY),
          linePaint,
        );

        int ml = (totalVolume * ingredient.percentage).toInt();

        _drawText(
          canvas,
          "${ingredient.name}\n${ml}ml",
          Offset(size.width + 5, centerY),
          10,
          Colors.white.withOpacity(animationValue),
        );

        labelY -= layerH;
      }
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset pos,
    double fontSize,
    Color color,
  ) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        height: 1.1,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(pos.dx - 45, pos.dy - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CoffeeCompositionPainter oldDelegate) => true;
}
