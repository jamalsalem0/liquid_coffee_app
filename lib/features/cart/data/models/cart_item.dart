import '../../../home/data/models/coffee_model.dart';

class CartItem {
  final CoffeeModel coffee;
  int quantity;

  CartItem({required this.coffee, this.quantity = 1});

  double get totalPrice => coffee.price * quantity;
}
