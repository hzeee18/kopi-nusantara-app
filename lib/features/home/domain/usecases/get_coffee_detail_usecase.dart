import 'package:dartz/dartz.dart';
import '../entities/coffee_entity.dart';
import '../repositories/coffee_repository.dart';

class GetCoffeeDetailUseCase {
  final CoffeeRepository _repository;

  GetCoffeeDetailUseCase(this._repository);

  Future<Either<String, CoffeeEntity>> call(String id) async {
    if (id.isEmpty) {
      return const Left('ID kopi tidak valid');
    }
    
    return await _repository.getCoffeeDetail(id);
  }
}
