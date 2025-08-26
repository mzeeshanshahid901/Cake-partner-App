
import 'package:cake_partner_app/src/modules/bakery/bakeyProfile/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel _user = UserModel(name: 'ABC Bakeshop', profileImage: 'assets/images/logo2.png');

  UserModel get user => _user;

  void updateName(String newName) {
    _user = UserModel(name: newName, profileImage: _user.profileImage);
    notifyListeners();
  }
}