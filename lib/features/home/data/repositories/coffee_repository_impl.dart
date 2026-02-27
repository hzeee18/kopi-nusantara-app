import 'package:dartz/dartz.dart';
import '../../domain/entities/coffee_entity.dart';
import '../../domain/repositories/coffee_repository.dart';
import '../datasources/coffee_remote_datasource.dart';

class CoffeeRepositoryImpl implements CoffeeRepository {
  final CoffeeRemoteDataSource _remoteDataSource;

  CoffeeRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<CoffeeEntity>>> getCoffeeList() async {
    try {
      final coffeeModels = await _remoteDataSource.getCoffeeList();
      final coffeeEntities = coffeeModels.map((model) => model.toEntity()).toList();
      return Right(coffeeEntities);
    } on Exception catch (e) {
      return Left(e.toString().replaceAll('Exception: ', ''));
    }
  }

  @override
  Future<Either<String, CoffeeEntity>> getCoffeeDetail(String id) async {
    try {
      final coffeeModel = await _remoteDataSource.getCoffeeDetail(id);
      return Right(coffeeModel.toEntity());
    } on Exception catch (e) {
      return Left(e.toString().replaceAll('Exception: ', ''));
    }
  }
}
