class Validators {
  Validators._();

  // A pragmatic, safe email pattern — good enough for client-side checks.
  // Real verification always happens server-side via Firebase Auth itself.
  static final RegExp _emailRegex = RegExp(
    r'^[\w\.\-\+]+@[\w\-]+\.[a-zA-Z]{2,}$',
  );

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Naam likhna zaroori hai';
    if (v.length < 2) return 'Naam bohat chhota hai';
    if (v.length > 60) return 'Naam bohat lamba hai';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email likhna zaroori hai';
    if (v.length > 254) return 'Email bohat lamba hai';
    if (!_emailRegex.hasMatch(v)) return 'Sahi email address likhein';
    return null;
  }

  /// For sign-up: enforce a reasonable minimum strength.
  static String? newPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password likhna zaroori hai';
    if (v.length < 8) return 'Kam az kam 8 characters ka password rakhein';
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(v);
    final hasDigit = RegExp(r'\d').hasMatch(v);
    if (!hasLetter || !hasDigit) {
      return 'Password mein letters aur numbers dono hon';
    }
    return null;
  }

  /// For login: just confirm it's not empty — Firebase decides validity.
  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password likhna zaroori hai';
    return null;
  }

  /// Normalizes user-entered email consistently everywhere (trim + lowercase)
  /// so "User@Email.com" and "user@email.com" are always treated as the same
  /// account and Firestore lookups stay consistent.
  static String normalizeEmail(String raw) => raw.trim().toLowerCase();
}
