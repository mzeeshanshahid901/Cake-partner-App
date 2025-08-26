import 'package:cake_partner_app/src/modules/bakery/addProduct/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetailsProvider with ChangeNotifier {
  final ProductModel _product = ProductModel(
    name: 'Vanilla Cake',
    category: 'Cakes',
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since...',
    price: 2500.0,
    sizes: ['01', '02', '03', '04'],
    flavors: ['Vanilla', 'Pineapple', 'Strawberry', 'Caramel'],
    totalItems: 48,
    orders: 12,
    itemsLeft: 36,
    imagePaths: [
      'assets/images/cake.png',
      'assets/images/cake1.png',
      'assets/images/cake1.png',
      'assets/images/cake1.png',
      'assets/images/cake1.png',
    ],
    mainImage: 'assets/images/cake.png',
  );

  int _selectedFlavorIndex = 0;
  int _selectedSizeIndex = 0;
  int _selectedImageIndex = 0;

  ProductModel get product => _product;
  int get selectedFlavorIndex => _selectedFlavorIndex;
  int get selectedSizeIndex => _selectedSizeIndex;
  int get selectedImageIndex => _selectedImageIndex;

  void selectFlavor(int index) {
    _selectedFlavorIndex = index;
    notifyListeners();
  }

  void selectSize(int index) {
    _selectedSizeIndex = index;
    notifyListeners();
  }

  void selectImage(int index) {
    _selectedImageIndex = index;
    notifyListeners();
  }
}
