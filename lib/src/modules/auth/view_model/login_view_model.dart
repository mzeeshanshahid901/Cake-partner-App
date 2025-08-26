// login_view_model.dart
import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  String _phoneNumber = '';

  String get phoneNumber => _phoneNumber;

  bool get isPhoneValid => _phoneNumber.isNotEmpty;

  void updatePhoneNumber(String value) {
    _phoneNumber = value;
    notifyListeners();
  }
}
