import '../../domain/entities/coffee_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<CoffeeEntity> coffees;

  HomeLoaded(this.coffees);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
