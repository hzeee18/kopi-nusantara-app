import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/logging/logger.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/entities/user_entity.dart';
import 'auth_state.dart';

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._logoutUseCase, this._authRepository, this._logger)
      : super(const AuthState.initial());

  final LogoutUseCase _logoutUseCase;
  final AuthRepository _authRepository;
  final Logger _logger;

  /// Dipanggil saat app pertama buka — restore session jika ada
  Future<void> restoreSession() async {
    _logger.d('Mencoba restore session dari local storage');
    final user = await _authRepository.getStoredSession();
    if (user != null) {
      _logger.i('Session ditemukan, user sudah login', data: {'userId': user.id});
      state = AuthState.authenticated(user);
    } else {
      _logger.i('Tidak ada session tersimpan, user perlu login');
      state = const AuthState.unauthenticated();
    }
  }

  void setAuthenticated(UserEntity user) {
    _logger.i('User terautentikasi', data: {'userId': user.id, 'email': user.email});
    state = AuthState.authenticated(user);
  }

  void setUnauthenticated() {
    _logger.d('Auth state diset ke unauthenticated');
    state = const AuthState.unauthenticated();
  }

  Future<void> logout() async {
    _logger.d('Memulai proses logout');
    final result = await _logoutUseCase();
    result.fold(
      (failure) {
        _logger.e('Logout gagal', data: {'error': failure});
      },
      (_) {
        _logger.i('Logout berhasil');
        state = const AuthState.unauthenticated();
      },
    );
  }
}
