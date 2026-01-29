import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/data/models/coffee_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesUpdated extends FavoritesState {
  final List<CoffeeModel> favorites;
  FavoritesUpdated(this.favorites);
}

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  final List<CoffeeModel> _favorites = [];

  void toggleFavorite(CoffeeModel coffee) {
    if (_favorites.any((item) => item.id == coffee.id)) {
      _favorites.removeWhere((item) => item.id == coffee.id);
    } else {
      _favorites.add(coffee);
    }
    emit(FavoritesUpdated(List.from(_favorites)));
  }

  bool isFavorite(String id) {
    return _favorites.any((item) => item.id == id);
  }
}
