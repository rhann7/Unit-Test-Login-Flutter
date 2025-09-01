class Validators {
  static bool isEmailValid(String email) {
    return email.contains('@') && email.contains('.');
  }

  static String? isEmailInvalid(String email) {
    if (email.isEmpty) { return 'Email tidak boleh kosong'; }
    if (!isEmailValid(email)) { return 'Email tidak valid'; }

    return null;
  }

  static bool isPasswordValid(String password) {
    final regex = RegExp(r'^[a-zA-Z0-9/]+$');
    if (password.isEmpty || password.length < 6 || !regex.hasMatch(password)) { return false; }

    return true;
  }

  static String? isPasswordInvalid(String password) {
    final regex = RegExp(r'^[a-zA-Z0-9/]+$');
    if (password.isEmpty) { return 'Password tidak boleh kosong'; }
    if (!isPasswordValid(password)) { return 'Password minimal 6 karakter'; }
    if (!regex.hasMatch(password)) return 'Password hanya boleh huruf, angka, atau "/"';

    return null;
  }

  static bool isLoginValid(String email, String password) {
    return isEmailValid(email) && isPasswordValid(password);
  }

  static String? isLoginInvalid(String email, String password) {
    final emailError = isEmailInvalid(email);
    if (emailError != null) { return emailError; }

    final passwordError = isPasswordInvalid(password);
    if (passwordError != null) { return passwordError; }

    return null;
  }
}