import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/data/models/coffee_model.dart';
import '../../data/models/cart_item.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<CartItem> _items = [];

  void addToCart(CoffeeModel coffee) {
    final index = _items.indexWhere((item) => item.coffee.id == coffee.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(coffee: coffee));
    }

    _emitUpdatedState();
  }

  void removeFromCart(CartItem item) {
    _items.remove(item);
    _emitUpdatedState();
  }

  void incrementItem(CartItem item) {
    item.quantity++;
    _emitUpdatedState();
  }

  void decrementItem(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      _emitUpdatedState();
    } else {}
    _emitUpdatedState();
  }

  void clearCart() {
    _items.clear();
    _emitUpdatedState();
  }

  void _emitUpdatedState() {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }

    emit(CartUpdated(cartItems: List.from(_items), totalAmount: total));
  }
}
