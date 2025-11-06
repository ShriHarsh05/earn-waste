import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  // This is a mock login.
  // In a real app, you'd call Firebase, an API, etc.
  Future<bool> login(String email, String password) async {
    // Show a loading spinner
    await Future.delayed(const Duration(seconds: 1));

    // Hardcoded credentials for testing
    if (email == 'paul.ayush@gmail.com' && password == 'Ayush@123') {
      _isLoggedIn = true;
      notifyListeners(); // Tell the app to rebuild
      return true;
    } else {
      return false; // Login failed
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    notifyListeners(); // Tell the app to rebuild
  }
}