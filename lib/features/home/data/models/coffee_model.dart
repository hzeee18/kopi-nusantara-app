import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/coffee_entity.dart';

part 'coffee_model.freezed.dart';
part 'coffee_model.g.dart';

@freezed
class CoffeeModel with _$CoffeeModel {
  const CoffeeModel._();

  const factory CoffeeModel({
    required String id,
    required String name,
    required String category,
    String? imageUrl,
  }) = _CoffeeModel;

  factory CoffeeModel.fromJson(Map<String, dynamic> json) =>
      _$CoffeeModelFromJson(json);

  CoffeeEntity toEntity() {
    return CoffeeEntity(
      id: id,
      name: name,
      category: category,
      imageUrl: imageUrl,
    );
  }
}