part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<CartItem> cartItems;
  final double totalAmount;

  CartUpdated({required this.cartItems, required this.totalAmount});
}
