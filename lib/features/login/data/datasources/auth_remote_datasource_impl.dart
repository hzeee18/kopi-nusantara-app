import 'package:dio/dio.dart';
import '../../../../core/logging/logger.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Logger _logger;

  AuthRemoteDataSourceImpl(this._logger);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    _logger.d('RemoteDataSource: request login ke API', data: {'email': email});
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (email == 'admin@kopi.com' && password == 'Admin123!') {
        _logger.i('RemoteDataSource: login sukses');
        final response = {
          'id': '1',
          'email': email,
          'name': 'Admin Kopi Nusantara',
          'token': 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
        };
        return UserModel.fromJson(response);
      }

      if (email == 'unverified@kopi.com') {
        _logger.w('RemoteDataSource: akun belum diverifikasi', data: {'email': email});
        throw DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 403,
            data: {'error_type': 'UNVERIFIED'},
            statusMessage: 'Akun belum diverifikasi. Silakan cek email Anda.',
          ),
        );
      }

      _logger.w('RemoteDataSource: kredensial tidak valid', data: {'email': email});
      throw DioException(
        requestOptions: RequestOptions(path: '/login'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/login'),
          statusCode: 401,
          data: {'error_type': 'INVALID_CREDENTIALS'},
          statusMessage: 'Email atau password salah',
        ),
      );
    } on DioException catch (e) {
      _logger.e('RemoteDataSource: DioException saat login',
          data: {'statusCode': e.response?.statusCode});
      if (e.response?.statusCode == 423) {
        throw Exception('ACCOUNT_LOCKED:${e.response?.statusMessage}');
      }
      if (e.response?.statusCode == 403) {
        throw Exception('UNVERIFIED:${e.response?.statusMessage}');
      }
      if (e.response?.statusCode == 401) {
        throw Exception('INVALID_CREDENTIALS:${e.response?.statusMessage}');
      }
      throw Exception('Terjadi kesalahan: ${e.message}');
    } catch (e) {
      if (e.toString().contains(':')) {
        rethrow;
      }
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  @override
  Future<void> logout() async {
    _logger.d('RemoteDataSource: request logout');
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _logger.i('RemoteDataSource: logout sukses');
    } catch (e) {
      _logger.e('RemoteDataSource: logout gagal', error: e);
      throw Exception('Terjadi kesalahan saat logout: $e');
    }
  }
}
