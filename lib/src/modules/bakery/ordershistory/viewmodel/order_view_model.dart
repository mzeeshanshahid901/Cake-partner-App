// Provider for managing product state
import 'package:cake_partner_app/src/modules/bakery/addProduct/model/product_model.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/rejected_bottomsheet.dart';
import 'package:flutter/material.dart';

class OrderProvider with ChangeNotifier {
  final ProductModel _product = ProductModel(
    name: 'Chocolate Cake',
    category: 'Cakes',
    description: 'Delicious chocolate cake with strawberries.',
    price: 5550,
    imagePaths: [
      'assets/images/cake.png',
      'assets/images/cake.png',
      'assets/images/cake.png',
      'assets/images/cake.png',
      'assets/images/cake.png',
    ],
 //   mainImage: 'assets/images/cake.png',
  );

  ProductModel get product => _product;

  Future<void> showRejectionReasonBottomSheet(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.5,
      minChildSize: 0.4,
      maxChildSize: 0.8,
      builder: (_, controller) => RejectionReasonBottomSheet(),
    ),
  );
}
}
