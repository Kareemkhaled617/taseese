class Validator {
  static String? validateEmailOrPhone(String value) {
    if (value.isEmpty) return "Email or phone is required";
    if (!RegExp(r'^[0-9]+$').hasMatch(value) &&
        !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return "Enter a valid email or phone number";
    }
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }
}
