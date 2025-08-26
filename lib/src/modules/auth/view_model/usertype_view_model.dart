import 'package:flutter/material.dart';


class UsertypeViewModel extends ChangeNotifier{
  String selectedUserType= '';

List<String> userTypes= [
  'Customer',
  'Rider',
  'Bakery',
];
int lastAnimatedIndex = -1; // Add this in your UsertypeViewModel
  void selectUserType(String userType){
  selectedUserType=userType;
  notifyListeners();
  }
}