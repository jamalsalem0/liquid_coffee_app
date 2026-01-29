import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquidcoffee/features/home/data/repo/home_repo.dart';
import '../../data/models/coffee_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<CoffeeModel> coffees;
  final String selectedCategory;
  HomeLoaded({required this.coffees, required this.selectedCategory});
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;

  HomeCubit(this._homeRepo) : super(HomeInitial());

  List<CoffeeModel> _allCoffees = [];

  Future<void> fetchCoffees() async {
    try {
      emit(HomeLoading());
      _allCoffees = await _homeRepo.fetchCoffees();
      emit(HomeLoaded(coffees: _allCoffees, selectedCategory: "All Coffee"));
    } catch (e) {
      emit(HomeError("Something went wrong"));
    }
  }

  void filterCoffees(String category) {
    if (_allCoffees.isEmpty) return;

    if (category == "All Coffee") {
      emit(HomeLoaded(coffees: _allCoffees, selectedCategory: category));
    } else {
      final filteredList = _allCoffees.where((coffee) {
        return coffee.type.toLowerCase() == category.toLowerCase();
      }).toList();

      emit(HomeLoaded(coffees: filteredList, selectedCategory: category));
    }
  }
}
