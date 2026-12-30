/// Inline validation rules for the local checkout delivery form.
abstract final class CheckoutValidation {
  static String? fullName(String? value) {
    final String name = value?.trim() ?? '';
    if (name.isEmpty) return 'Full name is required';
    return null;
  }

  static String? phone(String? value) {
    final String phone = value?.trim() ?? '';
    if (phone.isEmpty) return 'Phone number is required';
    if (RegExp(r'[^0-9+\-() ]').hasMatch(phone)) {
      return 'Enter a valid phone number';
    }
    final String digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 7 || digits.length > 15) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? city(String? value) {
    final String city = value?.trim() ?? '';
    if (city.isEmpty) return 'City is required';
    return null;
  }

  static String? address(String? value) {
    final String address = value?.trim() ?? '';
    if (address.isEmpty) return 'Address is required';
    return null;
  }
}
