import '../models/coffee_model.dart';

import 'static_data/cappuccino_data.dart';
import 'static_data/espresso_data.dart';
import 'static_data/latte_data.dart';
import 'static_data/flat_white_data.dart';

class CoffeeService {
  Future<List<CoffeeModel>> fetchCoffees() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      ...cappuccinoList,
      ...espressoList,
      ...latteList,
      ...flatWhiteList,
    ];
  }
}