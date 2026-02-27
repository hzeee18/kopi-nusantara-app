class PasswordValidator {
  static String? validate(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password tidak boleh kosong';
    }

    if (password.length < 8) {
      return 'Password minimal 8 karakter';
    }

    // Minimal 1 huruf besar
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password harus mengandung minimal 1 huruf besar';
    }

    // Minimal 1 angka
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Password harus mengandung minimal 1 angka';
    }

    // Minimal 1 karakter spesial
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return 'Password harus mengandung minimal 1 karakter spesial';
    }

    return null;
  }

  static List<String> getPasswordRequirements(String password) {
    final requirements = <String>[];

    if (password.length < 8) {
      requirements.add('Minimal 8 karakter');
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      requirements.add('Minimal 1 huruf besar');
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      requirements.add('Minimal 1 angka');
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      requirements.add('Minimal 1 karakter spesial');
    }

    return requirements;
  }
}
