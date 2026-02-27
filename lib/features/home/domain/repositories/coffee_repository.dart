import 'package:dartz/dartz.dart';
import '../entities/coffee_entity.dart';

abstract class CoffeeRepository {
  Future<Either<String, List<CoffeeEntity>>> getCoffeeList();
  Future<Either<String, CoffeeEntity>> getCoffeeDetail(String id);
}
