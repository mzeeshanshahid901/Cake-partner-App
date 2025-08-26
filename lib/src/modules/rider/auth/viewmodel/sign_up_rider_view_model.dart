import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RiderSignUpProvider extends ChangeNotifier {
  final riderNameController = TextEditingController();
  final riderVehicleNoController = TextEditingController();
  final riderEmailController = TextEditingController();
  final riderPhoneController = TextEditingController();
  final addressController = TextEditingController();
  //   File? _selectedImage;
  //    File? get selectedImage => _selectedImage;

  // Future<void> pickImageFromGallery() async {
  //   final ImagePicker _picker = ImagePicker();
  //   final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

  //   if (image != null) {
  //     _selectedImage = File(image.path);
  //     notifyListeners();
  //   }
  // }

  // void clearImage() {
  //   _selectedImage = null;
  //   notifyListeners();
  // }
  List<String> cityList = ["Lahore", "Karachi", "Islamabad"];
  String? selectedCity;

  List<String> dobList = ["01-01-1990", "01-02-1990","01-03-1990"];
  String? selecteDOB;

  // List<String> radiusList = ["5 km", "10 km", "20 km"];
  // String? selectedRadius;

  void setSelectedCity(String value) {
    selectedCity = value;
    notifyListeners();
  }

  void setSelectedDOB(String value) {
    selecteDOB = value;
    notifyListeners();
  }

  // void setSelectedRadius(String value) {
  //   selectedRadius = value;
  //   notifyListeners();
  // }
}
