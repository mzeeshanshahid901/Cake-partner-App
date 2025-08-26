import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/bakery_location_bottomsheet.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/bakery_location_card.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BakeryMapScreen extends StatefulWidget {
  final OrderModel order;
  const BakeryMapScreen({super.key, required this.order});

  @override
  State<BakeryMapScreen> createState() => _BakeryMapScreenState();
}

class _BakeryMapScreenState extends State<BakeryMapScreen> {
  @override
  void initState() {
    super.initState();

    // Show the modal bottom sheet after screen builds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => BakeryLocationBottomSheet(order: widget.order),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Placeholder map background
          Container(color: whiteColor),

          // You can add Google Map here if needed
        ],
      ),
    );
  }
}
