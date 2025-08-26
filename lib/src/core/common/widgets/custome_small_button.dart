import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomeSmallButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? fontSize; // Added optional fontSize
  final FontWeight? fontWeight; // Added optional fontWeight
  final VoidCallback onPressed;

  const CustomeSmallButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 96.w,
      height: height ?? 36.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.r),
            side: borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize?.sp ?? 12.sp, // Use passed fontSize if provided
            fontWeight: fontWeight ?? FontWeight.w500, // Use passed fontWeight if provided
            color: textColor ?? (backgroundColor != null ? Colors.white : Colors.black),
            fontFamily: 'Montserrat'
          ),
        ),
      ),
    );
  }
}
