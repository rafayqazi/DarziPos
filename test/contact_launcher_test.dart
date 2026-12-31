import 'package:darzipos/core/utils/contact_launcher.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes common Pakistani numbers for WhatsApp links', () {
    expect(
      ContactLauncher.normalizeWhatsAppNumber('0300-1234567'),
      '923001234567',
    );
    expect(
      ContactLauncher.normalizeWhatsAppNumber('+92 300 1234567'),
      '923001234567',
    );
    expect(
      ContactLauncher.normalizeWhatsAppNumber('3001234567'),
      '923001234567',
    );
  });

  test('preserves international numbers and rejects empty input', () {
    expect(
      ContactLauncher.normalizeWhatsAppNumber('+1 (415) 555-0132'),
      '14155550132',
    );
    expect(ContactLauncher.normalizeWhatsAppNumber('---'), isEmpty);
  });
}
