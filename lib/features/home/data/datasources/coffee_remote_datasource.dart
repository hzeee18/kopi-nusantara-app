import '../models/coffee_model.dart';

abstract class CoffeeRemoteDataSource {
  Future<List<CoffeeModel>> getCoffeeList();
  Future<CoffeeModel> getCoffeeDetail(String id);
}
