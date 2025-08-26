import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'custome_small_button.dart';

class SuccessDialog extends StatelessWidget {
  final VoidCallback onTrackOrder;

  const SuccessDialog({super.key, required this.onTrackOrder});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: SizedBox(
        height: 397.h,
        width: 340.w,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Stack(
            children: [
              /// Close Icon (Top Right)
              Positioned(
                right: 0,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              /// Dialog Content
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 80.h),

                  /// Circle with Check Icon
                  Container(
                    width: 90.w,
                    height: 90.w,
                    decoration: BoxDecoration(
                      color: yellowColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: SvgPicture.asset(ImageConstant.okIcon),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  /// Success Text
                  Text(
                    "Success !",
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Montserrat',
                      color: blackColor,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  /// Subtext
                  Text(
                    "Your order is successful.\nA receipt for this purchase has been sent to your email.",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'Montserrat',
                      color: greyColor5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 20.h),

                  /// Track Order Button
                  CustomeSmallButton(
                    text: "Track order",
                    onPressed: (){
                      Navigator.pushNamed(context, RoutesName.ordertracking);
                    },
                    borderColor: pinkColor,
                    textColor: pinkColor,
                    backgroundColor: Colors.transparent,
                    width: 270.w,
                    height: 38.h,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
