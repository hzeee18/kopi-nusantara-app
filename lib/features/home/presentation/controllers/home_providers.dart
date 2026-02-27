import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../../core/logging/logger_provider.dart';
import '../../data/datasources/coffee_remote_datasource.dart';
import '../../data/datasources/coffee_remote_datasource_impl.dart';
import '../../data/repositories/coffee_repository_impl.dart';
import '../../domain/repositories/coffee_repository.dart';
import '../../domain/usecases/get_coffee_list_usecase.dart';
import 'home_controller.dart';
import 'home_state.dart';
import 'nav_controller.dart';

final dioHomeProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(
    baseUrl: 'https://api.kopi-nusantara.com',
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));
});

final coffeeRemoteDataSourceProvider = Provider<CoffeeRemoteDataSource>((ref) {
  return CoffeeRemoteDataSourceImpl();
});

final coffeeRepositoryProvider = Provider<CoffeeRepository>((ref) {
  final datasource = ref.watch(coffeeRemoteDataSourceProvider);
  return CoffeeRepositoryImpl(datasource);
});

final getCoffeeListUseCaseProvider = Provider<GetCoffeeListUseCase>((ref) {
  final repository = ref.watch(coffeeRepositoryProvider);
  return GetCoffeeListUseCase(repository);
});

final homeControllerProvider =
    StateNotifierProvider<HomeController, HomeState>((ref) {
  final usecase = ref.watch(getCoffeeListUseCaseProvider);
  final logger = ref.watch(taggedLoggerProvider('HomeController'));
  return HomeController(getCoffeeListUseCase: usecase, logger: logger);
});

final navControllerProvider = StateNotifierProvider<NavController, int>((ref) {
  return NavController();
});
final searchQueryProvider = StateProvider<String>((ref) => '');

final passwordVisibilityProvider = StateProvider<bool>((ref) => true);