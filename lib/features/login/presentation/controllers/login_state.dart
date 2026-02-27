import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.validating() = _Validating;
  const factory LoginState.invalidInput({
    String? emailError,
    String? passwordError,
  }) = _InvalidInput;
  const factory LoginState.submitting() = _Submitting;
  const factory LoginState.success(UserEntity user) = _Success;
  const factory LoginState.error(String message, {String? errorType}) = _Error;
}
