import 'package:dartz/dartz.dart';
import '../../../../core/logging/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final Logger _logger;

  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource, this._logger);

  @override
  Future<Either<String, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    _logger.d('Repository: memulai proses login', data: {'email': email});
    try {
      final userModel = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      _logger.d('Login remote sukses, menyimpan session ke local storage');
      await _localDataSource.saveSession(userModel);
      _logger.i('Session berhasil disimpan', data: {'userId': userModel.id});
      return Right(userModel.toEntity());
    } on Exception catch (e) {
      final message = e.toString().replaceAll('Exception: ', '');
      _logger.e('Repository: login gagal', data: {'error': message});
      return Left(message);
    }
  }

  @override
  Future<Either<String, void>> logout() async {
    _logger.d('Repository: memulai proses logout');
    try {
      await _remoteDataSource.logout();
      await _localDataSource.clearSession();
      _logger.i('Session berhasil dihapus dari local storage');
      return const Right(null);
    } on Exception catch (e) {
      final message = e.toString().replaceAll('Exception: ', '');
      _logger.e('Repository: logout gagal', data: {'error': message});
      return Left(message);
    }
  }

  @override
  Future<UserEntity?> getStoredSession() async {
    _logger.d('Repository: membaca session dari local storage');
    final userModel = await _localDataSource.getSession();
    if (userModel != null) {
      _logger.d('Session ditemukan', data: {'userId': userModel.id});
    }
    return userModel?.toEntity();
  }
}
