import 'dart:io';
import 'package:cake_partner_app/src/modules/bakery/addProduct/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProductProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  List<String> sizeList = ["20", "30", "40"];
  String? selectedSize;
  List<String> flavourList = ["Chochlate", "PineApple"];
  String? selectedFalvour;

  void setSelectedSize(String value) {
    selectedSize = value;
    notifyListeners();
  }

  void setSelectedFlavour(String value) {
    selectedFalvour = value;
    notifyListeners();
  }

  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final descriptionController = TextEditingController();

  ProductModel _product = ProductModel();

  ProductModel get product => _product;

  List<File> productImagess = [];

  List<File> get productImages => productImagess;

  /// 🔽 Pick multiple images
Future<void> pickImages() async {
  final picker = ImagePicker();
  final pickedFiles = await picker.pickMultiImage(
    imageQuality: 85,
    maxWidth: 390,
    maxHeight: 390,
  );

  if (pickedFiles != null && pickedFiles.isNotEmpty) {
    // Append new images instead of replacing
    productImagess.addAll(pickedFiles.map((e) => File(e.path)));
    notifyListeners();
  }
}

void removeImage(int index) {
  if (index >= 0 && index < productImagess.length) {
    productImagess.removeAt(index);
    notifyListeners();
  }
}
  void setSizes(List<String> sizes) {
    _product.sizes = sizes;
    notifyListeners();
  }

  void setFlavors(List<String> flavors) {
    _product.flavors = flavors;
    notifyListeners();
  }

  void setQuantity(int quantity) {
    _product.quantity = quantity;
    notifyListeners();
  }

  void saveProduct() {
    if (formKey.currentState!.validate()) {
      _product.name = nameController.text.trim();
      _product.category = categoryController.text.trim();
      _product.description = descriptionController.text.trim();

      debugPrint('Product Saved: ${_product.name}');
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
