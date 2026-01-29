import '../models/coffee_model.dart';
import '../datasources/coffee_service.dart';

class HomeRepo {
  final CoffeeService _coffeeService;

  HomeRepo(this._coffeeService);

  Future<List<CoffeeModel>> fetchCoffees() async {
    try {
      return await _coffeeService.fetchCoffees();
    } catch (e) {
      rethrow;
    }
  }
}
