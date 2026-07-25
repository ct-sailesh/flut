class Validators {
  /// Simple phone regex checking international format or standard 10 digit format
  static bool isValidPhone(String value) {
    final cleanValue = value.replaceAll(RegExp(r'\s+\-\(\)'), '');
    if (cleanValue.isEmpty) return false;
    final phoneRegex = RegExp(r'^\+?[0-9]{10,14}$');
    return phoneRegex.hasMatch(cleanValue);
  }

  /// Verifies if OTP digit sequence matches typical 6-digit structure
  static bool isValidOtp(String value) {
    final otpRegex = RegExp(r'^[0-9]{6}$');
    return otpRegex.hasMatch(value);
  }

  /// Verifies email formatting structure
  static bool isValidEmail(String value) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$",
    );
    return emailRegex.hasMatch(value);
  }
}
