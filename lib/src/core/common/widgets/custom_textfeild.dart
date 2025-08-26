import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?) validator;
  

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    required this.keyboardType,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final isDescription = label.toLowerCase().contains('description')||label.toLowerCase().contains('rejection');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          _buildLabelWithAsterisk(context, label),
          SizedBox(height: 10.h),
        ],

        // 👇 No fixed height here; let TextFormField expand with error text
        TextFormField(
          minLines: isDescription ? 5 : 1,
          maxLines: isDescription ? null : 1,
          cursorColor: blackColor,
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
    fontFamily: 'Montserrat',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: blackColor,
          ),
          decoration: _buildInputDecoration(hintText),
          validator: validator,
        ),

        if (label.isNotEmpty) SizedBox(height: 10.h),
      ],
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      fillColor: blueGreyColor,
      filled: true,
      hintText: hint,
      isDense: true,
      hintStyle: TextStyle(
    fontFamily: 'Montserrat',
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: lightBlackColor2,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: greyColor2, width: 1.w),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: greyColor2, width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: greyColor2, width: 1.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: redColor, width: 1.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: redColor, width: 1.w),
      ),
    );
  }

  Widget _buildLabelWithAsterisk(BuildContext context, String label) {
    if (label.contains('*')) {
      final parts = label.split('*');
      return RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: parts[0],
              style: TextStyle(
    fontFamily: 'Montserrat',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: blackColor,
              ),
            ),
            TextSpan(
              text: '*',
              style: TextStyle(
    fontFamily: 'Montserrat',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: redColor,
              ),
            ),
            if (parts.length > 1)
              TextSpan(
                text: parts.sublist(1).join('*'),
              ),
          ],
        ),
      );
    } else {
      return Text(
        label,
        style: TextStyle(
    fontFamily: 'Montserrat',
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          color: blackColor,
        ),
      );
    }
  }
}
