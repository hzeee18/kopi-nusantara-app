import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/logging/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/validators/email_validator.dart';
import '../../domain/validators/password_validator.dart';
import 'login_state.dart';

class LoginController extends StateNotifier<LoginState> {
  final LoginUseCase _loginUseCase;
  final void Function(UserEntity user) _onLoginSuccess;
  final Logger _logger;

  LoginController(
    this._loginUseCase, {
    required void Function(UserEntity user) onLoginSuccess,
    required Logger logger,
  })  : _onLoginSuccess = onLoginSuccess,
        _logger = logger,
        super(const LoginState.initial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    _logger.d('Login attempt', data: {'email': email});
    state = const LoginState.validating();

    await Future.delayed(const Duration(milliseconds: 300));

    final emailError = EmailValidator.validate(email);
    final passwordError = PasswordValidator.validate(password);

    if (emailError != null || passwordError != null) {
      _logger.w('Validasi input gagal', data: {
        'emailError': emailError,
        'passwordError': passwordError,
      });
      state = LoginState.invalidInput(
        emailError: emailError,
        passwordError: passwordError,
      );
      return;
    }

    _logger.d('Validasi input lolos, mengirim request login');
    state = const LoginState.submitting();

    final result = await _loginUseCase(email: email, password: password);

    result.fold(
      (error) {
        String? errorType;
        String errorMessage = error;

        if (error.contains(':')) {
          final parts = error.split(':');
          errorType = parts[0];
          errorMessage = parts.sublist(1).join(':');
        }

        _logger.e('Login gagal', data: {
          'errorType': errorType,
          'message': errorMessage,
        });
        state = LoginState.error(errorMessage, errorType: errorType);
      },
      (user) {
        _logger.i('Login berhasil', data: {'userId': user.id, 'email': user.email});
        state = LoginState.success(user);
        _onLoginSuccess(user);
      },
    );
  }

  void reset() {
    _logger.d('State login di-reset ke initial');
    state = const LoginState.initial();
  }
}
