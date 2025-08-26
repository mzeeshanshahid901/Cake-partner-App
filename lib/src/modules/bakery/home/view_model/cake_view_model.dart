import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/cake_model.dart';

class CakeProvider extends ChangeNotifier {
  final List<CategoryModel> _categories = [
    CategoryModel(name: "Cake", image: "assets/images/cake1.png", isSelected: true),
    CategoryModel(name: "Cup Cake", image: "assets/images/cake1.png"),
    CategoryModel(name: "Brownies", image: "assets/images/cake1.png"),
    CategoryModel(name: "Pastry", image: "assets/images/cake1.png"),
    CategoryModel(name: "Doughnut", image: "assets/images/cake1.png"),
  ];

  final List<CakeModel> _cakes = [
    CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.7, price: 2500, items: 55, orders: 48),
    CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.3, price: 2200, items: 35, orders: 30),
     CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.3, price: 2200, items: 35, orders: 30),
      CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.3, price: 2200, items: 35, orders: 30),
       CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.3, price: 2200, items: 35, orders: 30),
        CakeModel(title: "Chocolate cake", image: "assets/images/cake2.png", rating: 4.3, price: 2200, items: 35, orders: 30),
  ];

  List<CategoryModel> get categories => _categories;
  List<CakeModel> get cakes => _cakes;

  void selectCategory(int index) {
    for (int i = 0; i < _categories.length; i++) {
      _categories[i].isSelected = i == index;
    }
    notifyListeners();
  }
}
