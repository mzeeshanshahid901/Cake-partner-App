import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/success_dialog_box.dart';

class CustomerPayment extends StatelessWidget {
  const CustomerPayment({super.key});
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // prevent outside tap
      builder: (BuildContext context) {
        return SuccessDialog(
          onTrackOrder: () {
            Navigator.pop(context);
            // 🔹 Add navigation to track order screen here
          },
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: whiteColor,
          elevation: 0,
          leading: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: IconButton(
              icon: SvgPicture.asset(
                ImageConstant.backIcon,
                color: blackColor,
                width: 32.w,
                height: 32.h,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          title: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: Text(
              "Payment",
              style: TextStyle(
                color: blackColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Payment Options Text
            Text(
              "Payment Options",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
                color: blackColor,
              ),
            ),
            SizedBox(height: 20.h),

            /// Cash on Delivery
            Row(
              children: [
                SvgPicture.asset('assets/icons/cod.svg'),
                SizedBox(width: 12.w),
                Text(
                  "Cash on Delivery",
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    color: blackColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Divider(color: greyColor4, thickness: 1),
            SizedBox(height: 12.h),

            /// Easypaisa
            Row(
              children: [
                Image.asset("assets/images/easy.png"),
                SizedBox(width: 12.w),
                Text(
                  "Easypaisa",
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    color: blackColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Divider(color: greyColor4, thickness: 1),
            SizedBox(height: 12.h),

            /// JazzCash
            Row(
              children: [
                Image.asset("assets/images/jazzcash.png"),
                SizedBox(width: 12.w),
                Text(
                  "JazzCash",
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    color: blackColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Divider(color: greyColor4, thickness: 1),
            const Spacer(),

            /// Reusable Button
            ReusableButton(
              text: "Continue",
              onPressed: () {
                _showSuccessDialog(context);
                },
              backgroundColor: yellowColor,
              textColor: whiteColor,
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
