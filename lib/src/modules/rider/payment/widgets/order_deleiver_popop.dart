import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliverySuccessPopup extends StatelessWidget {
  const DeliverySuccessPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: whiteColor,
      shadowColor: whiteColor,
      surfaceTintColor: whiteColor,
      child: Padding(
        padding: EdgeInsets.all(24.h),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/order.png", height: 135.h, width: 135.w),
            SizedBox(height: 8.h),
            Text(
              'Order is\ndelivered successfully',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Montserrat',
                color: blackColor3,
              ),
            ),
            SizedBox(height: 25.h),
            Text(
              'Please wait and check your order status under My Application',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                fontFamily: 'Montserrat',
                color: darkGreyColor3,
              ),
            ),
            SizedBox(height: 15.h),
            ReusableButton(
              text: "Okay",
              radius: 50.r,
              onPressed: (){
Navigator.pop(context);
              },
              backgroundColor: whiteColor,
              textColor: lightPinkColor,
              borderColor:lightPinkColor ,
            ),
          ],
        ),
      ),
    );
  }
}
