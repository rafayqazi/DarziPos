import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final khataUnlockedProvider = NotifierProvider<KhataUnlockController, bool>(
  KhataUnlockController.new,
);

class KhataUnlockController extends Notifier<bool> {
  @override
  bool build() => false;

  void unlock() => state = true;

  void lock() => state = false;
}

class PinLockService {
  const PinLockService._();

  static const _iterations = 60000;

  static Future<String> hashPin(String pin) async {
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      throw ArgumentError.value(pin, 'pin', 'PIN must contain four digits.');
    }
    return _hashSecret(pin);
  }

  static Future<bool> verifyPin(String pin, String storedHash) async {
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) return false;
    return _verifySecret(pin, storedHash);
  }

  static Future<String> hashPassword(String password) async {
    if (password.length < 6) {
      throw ArgumentError.value(
        password,
        'password',
        'Password must contain at least six characters.',
      );
    }
    return _hashSecret(password);
  }

  static Future<bool> verifyPassword(String password, String storedHash) async {
    if (password.length < 6) return false;
    return _verifySecret(password, storedHash);
  }

  static Future<String> _hashSecret(String secret) async {
    final random = Random.secure();
    final salt = List<int>.generate(16, (_) => random.nextInt(256));
    final digest = _pbkdf2(secret, salt);
    return 'pbkdf2-sha256:$_iterations:${_hex(salt)}:${_hex(digest)}';
  }

  static Future<bool> _verifySecret(String secret, String storedHash) async {
    final parts = storedHash.split(':');
    if (parts.length != 4 ||
        parts[0] != 'pbkdf2-sha256' ||
        int.tryParse(parts[1]) != _iterations) {
      return false;
    }
    final salt = _decodeHex(parts[2]);
    final expected = _decodeHex(parts[3]);
    if (salt == null || expected == null || expected.length != 32) return false;
    return _constantTimeEquals(_pbkdf2(secret, salt), expected);
  }

  static List<int> _pbkdf2(String secret, List<int> salt) {
    final hmac = Hmac(sha256, utf8.encode(secret));
    var block = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
    final derived = Uint8List.fromList(block);
    for (var iteration = 1; iteration < _iterations; iteration++) {
      block = hmac.convert(block).bytes;
      for (var index = 0; index < derived.length; index++) {
        derived[index] ^= block[index];
      }
    }
    return derived;
  }

  static String _hex(List<int> bytes) =>
      bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();

  static List<int>? _decodeHex(String value) {
    if (value.length.isOdd || !RegExp(r'^[0-9a-f]+$').hasMatch(value)) {
      return null;
    }
    return [
      for (var index = 0; index < value.length; index += 2)
        int.parse(value.substring(index, index + 2), radix: 16),
    ];
  }

  static bool _constantTimeEquals(List<int> left, List<int> right) {
    if (left.length != right.length) return false;
    var difference = 0;
    for (var index = 0; index < left.length; index++) {
      difference |= left[index] ^ right[index];
    }
    return difference == 0;
  }
}

typedef PasswordVerifier = Future<bool> Function(
  String password,
  String storedHash,
);

final passwordVerifierProvider = Provider<PasswordVerifier>(
  (ref) => PinLockService.verifyPassword,
);
