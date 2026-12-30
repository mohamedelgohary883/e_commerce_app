import 'package:e_commerce_app/features/orders/presentation/checkout_validation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CheckoutValidation', () {
    test('requires full name, city, and address', () {
      expect(CheckoutValidation.fullName(null), 'Full name is required');
      expect(CheckoutValidation.fullName('   '), 'Full name is required');
      expect(CheckoutValidation.fullName('Alex Morgan'), isNull);
      expect(CheckoutValidation.city(''), 'City is required');
      expect(CheckoutValidation.city('Alexandria'), isNull);
      expect(CheckoutValidation.address('  '), 'Address is required');
      expect(CheckoutValidation.address('12 Corniche Road'), isNull);
    });

    test('requires a plausible phone number', () {
      expect(CheckoutValidation.phone(null), 'Phone number is required');
      expect(CheckoutValidation.phone(''), 'Phone number is required');
      expect(CheckoutValidation.phone('12345'), 'Enter a valid phone number');
      expect(
        CheckoutValidation.phone('1234567890123456'),
        'Enter a valid phone number',
      );
      expect(
        CheckoutValidation.phone('+20 abc 000'),
        'Enter a valid phone number',
      );
      expect(CheckoutValidation.phone('+20 100 000 0000'), isNull);
      expect(CheckoutValidation.phone('(02) 1234-5678'), isNull);
    });
  });
}
