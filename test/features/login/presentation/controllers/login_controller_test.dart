import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kopi_nusantara/core/logging/logger.dart';
import 'package:kopi_nusantara/features/login/domain/entities/user_entity.dart';
import 'package:kopi_nusantara/features/login/domain/usecases/login_usecase.dart';
import 'package:kopi_nusantara/features/login/presentation/controllers/login_controller.dart';
import 'package:kopi_nusantara/features/login/presentation/controllers/login_state.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

/// Logger no-op untuk keperluan testing
class FakeLogger implements Logger {
  @override void v(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void d(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void i(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void w(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void e(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void c(String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void p(String m, {Map<String, dynamic>? data, Duration? duration}) {}
  @override void log(LogLevel level, String m, {Map<String, dynamic>? data, Object? error, StackTrace? stackTrace}) {}
  @override void setLogLevel(LogLevel level) {}
  @override LogLevel getLogLevel() => LogLevel.info;
  @override Logger child(String tag) => this;
}

void main() {
  late MockLoginUseCase mockUseCase;
  late List<UserEntity> capturedUsers;
  late LoginController controller;

  const tUser = UserEntity(
    id: '1',
    email: 'admin@kopi.com',
    name: 'Admin',
    token: 'token_123',
  );

  setUp(() {
    mockUseCase = MockLoginUseCase();
    capturedUsers = [];
    controller = LoginController(
      mockUseCase,
      onLoginSuccess: (user) => capturedUsers.add(user),
      logger: FakeLogger(),
    );
  });

  tearDown(() {
    controller.dispose();
  });

  group('LoginController - initial state', () {
    test('state awal harus initial', () {
      expect(controller.state, const LoginState.initial());
    });
  });

  group('LoginController - validasi input', () {
    test('email kosong → invalidInput dengan emailError', () async {
      await controller.login(email: '', password: 'Admin123!');

      expect(
        controller.state.whenOrNull(invalidInput: (emailError, _) => emailError),
        isNotNull,
      );
    });

    test('format email tidak valid → invalidInput dengan emailError', () async {
      await controller.login(email: 'bukan-email', password: 'Admin123!');

      controller.state.whenOrNull(
        invalidInput: (emailError, _) {
          expect(emailError, isNotNull);
        },
      );
    });

    test('email domain disposable → invalidInput dengan emailError', () async {
      await controller.login(
        email: 'user@mailinator.com',
        password: 'Admin123!',
      );

      controller.state.whenOrNull(
        invalidInput: (emailError, _) {
          expect(emailError, contains('disposable'));
        },
      );
    });

    test('password kosong → invalidInput dengan passwordError', () async {
      await controller.login(email: 'admin@kopi.com', password: '');

      controller.state.whenOrNull(
        invalidInput: (_, passwordError) {
          expect(passwordError, isNotNull);
        },
      );
    });

    test('password kurang dari 8 karakter → invalidInput', () async {
      await controller.login(email: 'admin@kopi.com', password: 'Ab1!');

      controller.state.whenOrNull(
        invalidInput: (_, passwordError) {
          expect(passwordError, isNotNull);
        },
      );
    });

    test('password tanpa huruf besar → invalidInput', () async {
      await controller.login(email: 'admin@kopi.com', password: 'admin123!');

      controller.state.whenOrNull(
        invalidInput: (_, passwordError) {
          expect(passwordError, isNotNull);
        },
      );
    });

    test('password tanpa angka → invalidInput', () async {
      await controller.login(email: 'admin@kopi.com', password: 'AdminABC!');

      controller.state.whenOrNull(
        invalidInput: (_, passwordError) {
          expect(passwordError, isNotNull);
        },
      );
    });

    test('password tanpa karakter spesial → invalidInput', () async {
      await controller.login(email: 'admin@kopi.com', password: 'Admin1234');

      controller.state.whenOrNull(
        invalidInput: (_, passwordError) {
          expect(passwordError, isNotNull);
        },
      );
    });

    test('input valid → usecase dipanggil, tidak masuk invalidInput', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(tUser));

      await controller.login(email: 'admin@kopi.com', password: 'Admin123!');

      verify(
        () => mockUseCase(email: 'admin@kopi.com', password: 'Admin123!'),
      ).called(1);
    });
  });

  group('LoginController - urutan state', () {
    test('state berubah: initial → validating → submitting → success', () async {
      final states = <LoginState>[];
      final listener = ProviderContainer();

      final testController = LoginController(
        mockUseCase,
        onLoginSuccess: (_) {},
        logger: FakeLogger(),
      );

      testController.addListener((state) => states.add(state), fireImmediately: false);

      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(tUser));

      await testController.login(email: 'admin@kopi.com', password: 'Admin123!');

      expect(states[0].whenOrNull(validating: () => true), isTrue);
      expect(states[1].whenOrNull(submitting: () => true), isTrue);
      expect(states[2].whenOrNull(success: (_) => true), isTrue);

      testController.dispose();
      listener.dispose();
    });
  });

  group('LoginController - skenario sukses', () {
    test('login sukses → state success dengan user yang benar', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(tUser));

      await controller.login(email: 'admin@kopi.com', password: 'Admin123!');

      controller.state.whenOrNull(
        success: (user) => expect(user, tUser),
      );
    });

    test('login sukses → onLoginSuccess callback dipanggil dengan user', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(tUser));

      await controller.login(email: 'admin@kopi.com', password: 'Admin123!');

      expect(capturedUsers, [tUser]);
    });
  });

  group('LoginController - skenario error', () {
    test('INVALID_CREDENTIALS → state error dengan errorType INVALID_CREDENTIALS', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Left('INVALID_CREDENTIALS:Email atau password salah'),
      );

      await controller.login(email: 'wrong@kopi.com', password: 'Wrong123!');

      controller.state.whenOrNull(
        error: (message, errorType) {
          expect(errorType, 'INVALID_CREDENTIALS');
          expect(message, 'Email atau password salah');
        },
      );
    });

    test('UNVERIFIED → state error dengan errorType UNVERIFIED', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async =>
            const Left('UNVERIFIED:Akun belum diverifikasi. Silakan cek email Anda.'),
      );

      await controller.login(email: 'unverified@kopi.com', password: 'Admin123!');

      controller.state.whenOrNull(
        error: (message, errorType) {
          expect(errorType, 'UNVERIFIED');
        },
      );
    });

    test('ACCOUNT_LOCKED → state error dengan errorType ACCOUNT_LOCKED', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          'ACCOUNT_LOCKED:Akun terkunci karena 3x percobaan login gagal.',
        ),
      );

      await controller.login(email: 'locked@kopi.com', password: 'Admin123!');

      controller.state.whenOrNull(
        error: (message, errorType) {
          expect(errorType, 'ACCOUNT_LOCKED');
        },
      );
    });

    test('error tanpa tipe → errorType null, message penuh', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Left('Terjadi kesalahan jaringan'));

      await controller.login(email: 'admin@kopi.com', password: 'Admin123!');

      controller.state.whenOrNull(
        error: (message, errorType) {
          expect(errorType, isNull);
          expect(message, 'Terjadi kesalahan jaringan');
        },
      );
    });

    test('login gagal → onLoginSuccess tidak dipanggil', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Left('INVALID_CREDENTIALS:salah'),
      );

      await controller.login(email: 'wrong@kopi.com', password: 'Wrong123!');

      expect(capturedUsers, isEmpty);
    });
  });

  group('LoginController - reset', () {
    test('reset() mengembalikan state ke initial', () async {
      when(
        () => mockUseCase(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Right(tUser));

      await controller.login(email: 'admin@kopi.com', password: 'Admin123!');
      expect(controller.state.whenOrNull(success: (_) => true), isTrue);

      controller.reset();
      expect(controller.state, const LoginState.initial());
    });
  });
}


