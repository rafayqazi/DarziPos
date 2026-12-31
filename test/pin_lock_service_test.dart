import 'package:darzipos/core/security/pin_lock_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('password hashes verify only the matching password', () async {
    final hash = await PinLockService.hashPassword('tailor123');

    expect(await PinLockService.verifyPassword('tailor123', hash), isTrue);
    expect(await PinLockService.verifyPassword('wrong123', hash), isFalse);
    expect(await PinLockService.verifyPassword('short', hash), isFalse);
  });

  test('password hashing rejects passwords shorter than six characters', () {
    expect(() => PinLockService.hashPassword('short'), throwsArgumentError);
  });

  test('PIN hash remains restricted to four numeric digits', () async {
    final hash = await PinLockService.hashPin('7391');

    expect(await PinLockService.verifyPin('7391', hash), isTrue);
    expect(await PinLockService.verifyPin('7392', hash), isFalse);
    expect(await PinLockService.verifyPin('739', hash), isFalse);
  });
}
