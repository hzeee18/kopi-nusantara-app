import 'package:freezed_annotation/freezed_annotation.dart';

part 'coffee_entity.freezed.dart';

@freezed
class CoffeeEntity with _$CoffeeEntity {
  const factory CoffeeEntity({
    required String id,
    required String name,
    required String category,
    String? imageUrl,
  }) = _CoffeeEntity;
}