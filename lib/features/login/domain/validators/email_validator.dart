class EmailValidator {
  static const List<String> _disposableDomains = [
    'tempmail.com',
    'mailinator.com',
    'guerrillamail.com',
    '10minutemail.com',
    'throwaway.email',
    'temp-mail.org',
    'fakeinbox.com',
    'yopmail.com',
  ];

  static String? validate(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email tidak boleh kosong';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Format email tidak valid';
    }

    final domain = email.split('@').last.toLowerCase();
    if (_disposableDomains.contains(domain)) {
      return 'Email dengan domain disposable tidak diperbolehkan';
    }

    return null;
  }
}
