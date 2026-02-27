# Architecture Guide

Clean Architecture + Riverpod. Satu aturan utama: **dependensi hanya boleh mengarah ke dalam**.

```
Presentation → Domain ← Data
```

Domain tidak tahu Flutter, Dio, atau apapun dari luar. Pure Dart.

---

## Struktur Folder

```
lib/
├── core/                          # shared, lintas fitur
│   ├── error/                     # exceptions & failures
│   ├── logging/                   # Logger interface, ConsoleLogger, NoOpLogger
│   ├── providers/                 # storage_providers.dart
│   ├── router/                    # app_router.dart + auth redirect guard
│   ├── storage/                   # LocalStorageService (wrapper SharedPreferences)
│   ├── theme/                     # AppColors, AppTextStyles, AppTheme
│   └── ui/
│       ├── inputs/                # AppTextField, AppSearchField
│       └── navigation/            # AppBottomNavigation
│
└── features/
    ├── login/
    │   ├── data/                  # UserModel, AuthRepositoryImpl, datasources
    │   ├── domain/                # UserEntity, AuthRepository, LoginUseCase, validators
    │   └── presentation/
    │       ├── controllers/       # LoginController, AuthController, login_providers.dart
    │       ├── screens/           # login_screen.dart
    │       └── widgets/           # login_header, login_form, login_actions
    │
    └── home/
        ├── data/                  # CoffeeModel, CoffeeRepositoryImpl, datasources
        ├── domain/                # CoffeeEntity, CoffeeRepository, use cases
        └── presentation/
            ├── controllers/       # HomeController, NavController, home_providers.dart
            ├── screens/           # home_shell, dashboard, cart, favorites, profile
            └── widgets/           # header_widget, home_app_bar, coffee_card, tab_bar
```

---

## Layer

**Domain** — inti fitur. Entity, repository interface, use case. Tidak ada import Flutter.

**Data** — implementasi. Model (Freezed + fromJson/toEntity), datasource, repository impl. Exception diubah jadi `Either` di sini, tidak bocor ke atas.

**Presentation** — UI. Controller pegang state, screen cuma render, widget reusable di `widgets/`.

**DI** — di `login_providers.dart` dan `home_providers.dart`. Riverpod yang sambungkan interface domain ke implementasi data.

---

## State

Setiap controller punya sealed state class di-generate Freezed. Compiler akan komplain kalau ada state yang tidak dihandle di `.when()`.

`LoginState`: `initial` → `validating` → `submitting` → `success(user)` / `error(message, errorType)` / `invalidInput(emailError, passwordError)`

`AuthState`: `initial` → `authenticated(user)` / `unauthenticated`

`HomeState`: `initial` → `loading` → `loaded(coffees, filtered)` / `error(message)`

---

## Keputusan Desain

**Either untuk error** — tidak ada `throw` di domain. Semua return `Either<String, T>`. UI tinggal `.fold()`.

**Controller tidak import Riverpod** — `LoginController` dan `HomeController` terima dependensi lewat constructor, jadi bisa ditest seperti class biasa tanpa setup `ProviderContainer`.

**Logger diinjeksikan** — debug/profile pakai `ConsoleLogger`, release pakai `NoOpLogger`. Switch otomatis lewat `kReleaseMode` di `logger_provider.dart`.

**Persistent session** — setelah login, sesi disimpan ke SharedPreferences via `LocalStorageService`. `restoreSession()` dipanggil sebelum `runApp` agar GoRouter sudah punya state auth yang benar saat pertama evaluate route.

**Navigasi** — GoRouter dengan `redirect` guard yang watch `authControllerProvider`. Belum auth → `/login`. Sudah auth di `/login` → `/home`.

**Storage** — `SharedPreferences` tidak dipanggil langsung dari datasource, semua lewat `LocalStorageService`. Provider-nya di `core/providers/storage_providers.dart`, di-override dari `main()` lewat `sharedPreferencesProvider`.

**Reusable inputs** — `AppTextField` (underline, login) dan `AppSearchField` (pill + clear button, header) tinggal di `core/ui/inputs/` agar tidak ada duplikasi styling.

---

## Testing

Unit test di `test/features/login/presentation/controllers/login_controller_test.dart` — 19 test case untuk `LoginController`. Mock dependensi pakai `mocktail`, inject `FakeLogger` agar tidak ada output saat test.

Widget test: pakai `ProviderScope` dengan `overrides` untuk swap provider ke versi fake.

---

## DO NOT :

- Import `flutter` di `domain/`
- Panggil `SharedPreferences` langsung — lewat `LocalStorageService`
- Taruh logika bisnis di controller — controller cukup panggil use case
- Hardcode warna atau font inline — semua lewat `AppColors` dan `AppTextStyles`
- Provider yang butuh async init di-throw error saat diakses — harus di-override dari `main()`
