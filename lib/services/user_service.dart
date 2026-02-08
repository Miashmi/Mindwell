import 'package:flutter/material.dart';

class UserService extends ChangeNotifier {
  String _userName = 'John Doe';
  String _userEmail = 'john.doe@company.com';
  bool _isDarkMode = false;

  String get userName => _userName;
  String get userEmail => _userEmail;
  bool get isDarkMode => _isDarkMode;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void saveUserData(String name, String email) {
    _userName = name;
    _userEmail = email;
    notifyListeners();
  }
  
  void updateUserName(String name) {
    _userName = name;
    notifyListeners();
  }
  
  void updateUserEmail(String email) {
    _userEmail = email;
    notifyListeners();
  }
}