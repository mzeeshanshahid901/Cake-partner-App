import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/order_history_card.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/bakery_location_card.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/deleived_bottomsheet.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArrivedBottomSheetBottomSheet extends StatelessWidget {
  final OrderModel order;

  const ArrivedBottomSheetBottomSheet({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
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
              action:ReusableButton(
                      text:"Arrived",
                      onPressed: (){

                         Navigator.pop(context);
                  showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => DeleiveredBottomSheetBottomSheet(order: order),
      );
                      },
                      backgroundColor: const Color.fromARGB(255, 252, 216, 140).withValues(alpha: 0.7),
                      textColor: whiteColor,
                      radius: 50.r,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
