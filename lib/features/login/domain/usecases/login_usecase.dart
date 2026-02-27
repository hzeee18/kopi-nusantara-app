import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;
  static final Map<String, int> _loginAttempts = {};
  static final Map<String, DateTime> _lockedAccounts = {};

  LoginUseCase(this._repository);

  Future<Either<String, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    // Check account locking (business logic, bukan API concern)
    if (_lockedAccounts.containsKey(email)) {
      final lockedUntil = _lockedAccounts[email]!;
      if (DateTime.now().isBefore(lockedUntil)) {
        return const Left(
          'ACCOUNT_LOCKED:Akun terkunci karena 3x percobaan login gagal. Coba lagi dalam 15 menit.',
        );
      } else {
        _lockedAccounts.remove(email);
        _loginAttempts.remove(email);
      }
    }

    final result = await _repository.login(email: email, password: password);

    result.fold(
      (error) {
        // Handle invalid credentials - track attempts
        if (error.contains('INVALID_CREDENTIALS')) {
          _loginAttempts[email] = (_loginAttempts[email] ?? 0) + 1;

          // Lock account after 3 failed attempts
          if (_loginAttempts[email]! >= 3) {
            _lockedAccounts[email] = DateTime.now().add(const Duration(minutes: 15));
            _loginAttempts[email] = 0;
          }
        }
      },
      (user) {
        _loginAttempts.remove(email);
      },
    );

    return result;
  }
}
