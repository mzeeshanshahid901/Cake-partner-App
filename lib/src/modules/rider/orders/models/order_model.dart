// models/order_model.dart
class OrderModel {
  final String id;
  final String bakeryName;
  final String bakeryAddress;
  final String deliveryAddress;
  final List<String> productImages;
  final String? price;

  OrderModel({
    required this.id,
    required this.bakeryName,
    required this.bakeryAddress,
    required this.deliveryAddress,
    required this.productImages,
    this.price,
  });
}
