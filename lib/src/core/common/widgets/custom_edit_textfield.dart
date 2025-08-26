import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomEditTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool isValid;

  const CustomEditTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.isValid = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            fontFamily: "Montserrat",
            color: greyColor5,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          suffixIcon: isValid
              ? Padding(
            padding: EdgeInsets.all(15.h), // keeps it aligned
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: yellowColor,
              ),
              child: const Icon(
                Icons.check,
                color: whiteColor,
                size: 12, // ✅ smaller check icon
              ),
            ),
          )
              : null,
        ),
      ),
    );
  }
}
