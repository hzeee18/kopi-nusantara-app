import 'package:dartz/dartz.dart';
import '../entities/coffee_entity.dart';
import '../repositories/coffee_repository.dart';

class GetCoffeeListUseCase {
  final CoffeeRepository _repository;

  GetCoffeeListUseCase(this._repository);

  Future<Either<String, List<CoffeeEntity>>> call() async {
    return await _repository.getCoffeeList();
  }
}
