import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/order_history_card.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/viewmodel/map_provider.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/bakery_location_card.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class DeleiveredBottomSheetBottomSheet extends StatelessWidget {
  final OrderModel order;


  const DeleiveredBottomSheetBottomSheet({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final provider =Provider.of<MapProvider>(context,);
    bool _moreTapped = false;
    int _showMoreIndex = 3;
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        ),
        child: Wrap(
          children: [
            OrderItemCard(
              customerName: order.bakeryName,
              addressTitle: "Delivery",
              address: order.deliveryAddress,
              images: order.productImages,
              scrollController: ScrollController(),
              moreTapped: _moreTapped,
              showMoreIndex: _showMoreIndex,
              action:Consumer<MapProvider>(
  builder: (context, provider, child) {
    return ReusableButton(
      text: provider.isDeleivered == false ? "Deliver" : "Get Payment",
      onPressed: () {
    if( provider.isDeleivered==false){
      provider.updateIsDeleivered(true);
    }
    else{
     Navigator.pushNamed(context, RoutesName.paymentScreen, arguments: order);
    }
      },
      backgroundColor: yellowColor,
      textColor: whiteColor,
      radius: 50.r,
    );
  },
),

            ),
          ],
        ),
      ),
    );
  }
}
