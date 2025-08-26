import 'package:cake_partner_app/src/core/common/widgets/custome_small_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFieldWithButton extends StatelessWidget {
  final double width;
  final double height;
  final String hintText;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final Color buttonColor;

  const CustomTextFieldWithButton({
    super.key,
    required this.width,
    required this.height,
    required this.hintText,
    required this.buttonText,
    required this.onButtonPressed,
    required this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: greyColor3,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: 'Montserrat',
                fontSize: 14.sp,
            color: greyColor5
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
          border: InputBorder.none,
          suffixIcon: CustomeSmallButton(
            text: buttonText,
            onPressed: onButtonPressed,
            backgroundColor: pinkColor,
            textColor: blackColor, // <-- Add color here
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
