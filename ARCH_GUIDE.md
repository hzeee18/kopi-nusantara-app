# Architecture Guide

Clean Architecture + Riverpod. Satu aturan utama: **dependensi hanya boleh mengarah ke dalam**.

```
Presentation → Domain ← Data
```

Domain tidak tahu Flutter, Dio, atau apapun dari luar. Pure Dart.

---

## Layer

**Domain** — inti fitur. Entity, repository interface, use case. Tidak ada import Flutter.

**Data** — implementasi. Model (Freezed + fromJson), datasource, repository impl. Exception diubah jadi `Either` di sini, tidak bocor ke atas.

**Presentation** — UI. Controller pegang state, screen cuma render, widget reusable di `widgets/`.

**DI** — di `[feature]_providers.dart`. Riverpod yang sambungkan interface domain ke implementasi data.

---

## Keputusan Desain

**Either untuk error** — tidak ada `throw` di domain. Semua return `Either<String, T>`. UI tinggal `.fold()`.

**Controller tidak import Riverpod** — dependensi masuk lewat constructor, jadi bisa ditest seperti class biasa.

**Logger diinjeksikan** — debug pakai `ConsoleLogger`, release pakai `NoOpLogger`. Tidak ada log bocor ke production.

**Persistent session** — setelah login, sesi disimpan ke SharedPreferences. `restoreSession()` dipanggil sebelum `runApp` agar GoRouter sudah punya state auth yang benar saat pertama evaluate route.

**Navigasi** — GoRouter dengan `redirect` guard yang watch `authControllerProvider`. Belum auth → redirect ke `/login`. Sudah auth → redirect ke `/home`.

**Storage** — `SharedPreferences` tidak dipanggil langsung dari datasource, semua lewat `LocalStorageService`. Ganti storage engine cukup di satu tempat.

---

## Testing

Unit test: mock dependensi pakai `mocktail`, test use case dan controller secara terisolasi.

Widget test: pakai `ProviderScope` dengan `overrides` untuk swap provider ke versi fake.

---

## Yang Tidak Boleh

- Import `flutter` di `domain/`
- Panggil `SharedPreferences` langsung — lewat `LocalStorageService`
- Taruh logika bisnis di controller — controller cukup panggil use case
- Hardcode warna atau font inline — semua lewat `AppColors` dan `AppTextStyles`