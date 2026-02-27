import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../../core/logging/logger_provider.dart';
import '../../../../core/providers/storage_providers.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/auth_local_datasource_impl.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_remote_datasource_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'login_controller.dart';
import 'login_state.dart';
import 'auth_controller.dart';
import 'auth_state.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.kopi-nusantara.com',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final logger = ref.watch(taggedLoggerProvider('AuthRemoteDataSource'));
  return AuthRemoteDataSourceImpl(logger);
});

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return AuthLocalDataSourceImpl(storage);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  final logger = ref.watch(taggedLoggerProvider('AuthRepository'));
  return AuthRepositoryImpl(remoteDataSource, localDataSource, logger);
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository);
});

final loginControllerProvider =
    StateNotifierProvider<LoginController, LoginState>((ref) {
      final loginUseCase = ref.watch(loginUseCaseProvider);
      final logger = ref.watch(taggedLoggerProvider('LoginController'));
      return LoginController(
        loginUseCase,
        onLoginSuccess: (user) {
          ref.read(authControllerProvider.notifier).setAuthenticated(user);
        },
        logger: logger,
      );
    });

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    final logoutUseCase = ref.watch(logoutUseCaseProvider);
    final authRepository = ref.watch(authRepositoryProvider);
    final logger = ref.watch(taggedLoggerProvider('AuthController'));
    return AuthController(logoutUseCase, authRepository, logger);
  },
);

final passwordVisibilityProvider = StateProvider<bool>((ref) => true);

// Form input values - use StateProvider untuk persistence across rebuilds
final emailInputProvider = StateProvider<String>((ref) => '');
final passwordInputProvider = StateProvider<String>((ref) => '');
