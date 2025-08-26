import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BakerySignUpProvider extends ChangeNotifier {
  final bakeryNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final businessNoController = TextEditingController();
  final descriptionController = TextEditingController();
    File? _selectedImage;
     File? get selectedImage => _selectedImage;

  Future<void> pickImageFromGallery() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      _selectedImage = File(image.path);
      notifyListeners();
    }
  }

  void clearImage() {
    _selectedImage = null;
    notifyListeners();
  }
  List<String> cityList = ["Lahore", "Karachi", "Islamabad"];
  String? selectedCity;

  List<String> timeList = ["8 AM - 5 PM", "10 AM - 7 PM"];
  String? selectedTime;

  List<String> radiusList = ["5 km", "10 km", "20 km"];
  String? selectedRadius;

  void setSelectedCity(String value) {
    selectedCity = value;
    notifyListeners();
  }

  void setSelectedTime(String value) {
    selectedTime = value;
    notifyListeners();
  }

  void setSelectedRadius(String value) {
    selectedRadius = value;
    notifyListeners();
  }
}
