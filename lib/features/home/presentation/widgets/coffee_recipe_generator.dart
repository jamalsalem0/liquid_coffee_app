import 'package:flutter/material.dart';

class CoffeeIngredient {
  final String name;
  final Color color;
  final double ratio;

  CoffeeIngredient(this.name, this.color, this.ratio);
}

class CoffeeRecipeGenerator {
  static const Color colorEspresso = Color(0xFF4B2C20);
  static const Color colorWater = Color(0xFFB3E5FC);
  static const Color colorMilk = Color(0xFFF5F5F0);
  static const Color colorFoam = Color(0xFFFFF8E1);
  static const Color colorChocolate = Color(0xFF3E2723);

  static List<CoffeeIngredient> getIngredients(String coffeeName) {
    final name = coffeeName.toLowerCase();

    if (name.contains('espresso')) {
      return [
        CoffeeIngredient("Espresso", colorEspresso, 0.90),
        CoffeeIngredient("Crema", const Color(0xFFC69C7F), 0.10),
      ];
    }

    if (name.contains('americano')) {
      return [
        CoffeeIngredient("Hot Water", colorWater, 0.70),
        CoffeeIngredient("Espresso", colorEspresso, 0.30),
      ];
    }

    if (name.contains('cappuccino')) {
      return [
        CoffeeIngredient("Espresso", colorEspresso, 0.33),
        CoffeeIngredient("Steamed Milk", colorMilk, 0.33),
        CoffeeIngredient("Foam", colorFoam, 0.34),
      ];
    }

    if (name.contains('latte')) {
      return [
        CoffeeIngredient("Espresso", colorEspresso, 0.20),
        CoffeeIngredient("Steamed Milk", colorMilk, 0.60),
        CoffeeIngredient("Foam", colorFoam, 0.20),
      ];
    }

    if (name.contains('mocha')) {
      return [
        CoffeeIngredient("Espresso", colorEspresso, 0.20),
        CoffeeIngredient("Chocolate", colorChocolate, 0.20),
        CoffeeIngredient("Steamed Milk", colorMilk, 0.40),
        CoffeeIngredient("Whipped Cream", colorFoam, 0.20),
      ];
    }

    return [
      CoffeeIngredient("Coffee", colorEspresso, 0.30),
      CoffeeIngredient("Milk", colorMilk, 0.70),
    ];
  }
}
