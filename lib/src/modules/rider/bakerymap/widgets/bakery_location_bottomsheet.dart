import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/bakery_location_card.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/widgets/customer_location_bottom_sheet.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BakeryLocationBottomSheet extends StatelessWidget {
  final OrderModel order;

  const BakeryLocationBottomSheet({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return SafeArea( // ✅ Avoid overlap with system bars
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        ),
        child: Wrap(
          children: [
            BakeryLocationCard(
             order: order,
              action: ReusableButton(
                radius: 50.r,
                text: "Start",
                onPressed: () {
                   Navigator.pop(context);
                  showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => CustmerLocationBottomSheet(order: order),
      );
                },
                backgroundColor: yellowColor,
                textColor: whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
