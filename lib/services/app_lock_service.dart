import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLockService {
  static const String _pinHashKey = 'void_money_pin_hash_v1';
  static const String _salt = 'void_money_offline_salt_v1';

  final FlutterSecureStorage _secure = const FlutterSecureStorage();
  final LocalAuthentication _localAuth = LocalAuthentication();

  String _hashPin(String pin) {
    final bytes = utf8.encode('$_salt:$pin');
    return sha256.convert(bytes).toString();
  }

  Future<void> savePin(String pin) async {
    final digest = _hashPin(pin);
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_pinHashKey, digest);
    } else {
      await _secure.write(key: _pinHashKey, value: digest);
    }
  }

  Future<void> clearPin() async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_pinHashKey);
    } else {
      await _secure.delete(key: _pinHashKey);
    }
  }

  Future<bool> verifyPin(String pin) async {
    String? stored;
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      stored = prefs.getString(_pinHashKey);
    } else {
      stored = await _secure.read(key: _pinHashKey);
    }
    if (stored == null) return true;
    return stored == _hashPin(pin);
  }

  Future<bool> canUseBiometrics() async {
    if (kIsWeb) return false;
    try {
      final supported = await _localAuth.isDeviceSupported();
      final canCheck = await _localAuth.canCheckBiometrics;
      return supported && canCheck;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticateBiometric() async {
    if (kIsWeb) return false;
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Unlock Void Money',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}
