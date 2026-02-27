# Kopi Nusantara

Aplikasi pemesanan kopi — Flutter + Clean Architecture + Riverpod.
UI di-slicing dari [Figma community file](https://www.figma.com/design/dpM04gcatuJj16K27XWZJs/COFFEE-SHOP-APP--Community-?node-id=1-40&t=gWCG6xI18pvdUKvo-1) dengan beberapa penyesuaian.

---

## Cara Menjalankan

**Requirements:** Flutter 3.29.2+, Dart 3.7.2+, CocoaPods 1.16+ (iOS)

```bash
flutter pub get
cd ios && pod install && cd ..   # khusus iOS
flutter run
```

```bash
flutter test   # unit test
dart run build_runner build --delete-conflicting-outputs   # regenerasi Freezed
```

> Android: jalankan `flutter doctor --android-licenses` jika ada peringatan lisensi.

---

## Arsitektur

Feature-first Clean Architecture. Dependensi hanya boleh ke dalam: `Presentation → Domain ← Data`.

Detail lengkap di [ARCH_GUIDE.md](./ARCH_GUIDE.md).

---

## Login Logic

- Validasi di `domain/validators/` — tidak di UI
- State: `initial` → `validating` → `submitting` → `success` / `error` / `invalidInput`
- Skenario dummy API: sukses, kredensial salah, belum verifikasi, terkunci setelah 3x gagal
- Persistent session via SharedPreferences — user yang sudah login tidak perlu login ulang

**Akun untuk testing:**

| Email | Password | Hasil |
|---|---|---|
| `admin@kopi.com` | `Admin123!` | Login sukses |
| `unverified@kopi.com` | _(bebas)_ | Error: akun belum diverifikasi |
| _(email lain)_ | _(bebas)_ | Error: kredensial salah |

> Login gagal 3x dengan email yang sama akan mengunci akun selama 15 menit.

---

## Testing

19 test case untuk `LoginController` — validasi email/password, alur state, skenario sukses & error.

```bash
flutter test test/features/login/presentation/controllers/login_controller_test.dart --reporter=expanded
```