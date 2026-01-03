import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class AuthProvider extends ChangeNotifier {
  final LocalAuthentication _auth = LocalAuthentication();
  bool isUnlocked = false;

  Future<void> unlockVault() async {
    try {
      bool authenticated = await _auth.authenticate(
        localizedReason: 'Scan fingerprint to unlock vault',
      );

      isUnlocked = authenticated;
      notifyListeners();
    } catch (e) {
      isUnlocked = false;
      notifyListeners();
    }
  }

  void lockVault() {
    isUnlocked = false;
    notifyListeners();
  }
}
