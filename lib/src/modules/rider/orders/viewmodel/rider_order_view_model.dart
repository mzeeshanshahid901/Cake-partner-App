// providers/order_provider.dart
import 'package:flutter/material.dart';
import '../models/order_model.dart';

class OrderProviderRider extends ChangeNotifier {
  List<OrderModel> _orders = [
    OrderModel(
      id: "#12345678",
       price: "5000",
      bakeryName: "XYZ Bakery",
      bakeryAddress: "XYZ Bakery, Abc city, Near Def town, Province 400069",
      deliveryAddress: "201/D, Abc city, Near Def town, Province 400069",
      productImages: [
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
      ],
    ),

     OrderModel(
      id: "#12345678",
       price: "8000",
      bakeryName: "XYZ Bakery",
      bakeryAddress: "XYZ Bakery, Abc city, Near Def town, Province 400069",
      deliveryAddress: "201/D, Abc city, Near Def town, Province 400069",
      productImages: [
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
      ],
    ),

     OrderModel(
      price: "6000",
      id: "#12345678",
      bakeryName: "XYZ Bakery",
      bakeryAddress: "XYZ Bakery, Abc city, Near Def town, Province 400069",
      deliveryAddress: "201/D, Abc city, Near Def town, Province 400069",
      productImages: [
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
        "assets/images/cake1.png",
        "assets/images/cake.png",
      ],
    ),
    // Add more orders if needed
  ];

  List<OrderModel> get orders => _orders;

  void acceptOrder(String id) {
    _orders.removeWhere((order) => order.id == id);
    notifyListeners();
  }

  void rejectOrder(String id) {
    _orders.removeWhere((order) => order.id == id);
    notifyListeners();
  }
}
