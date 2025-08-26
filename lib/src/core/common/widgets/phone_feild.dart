import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class CustomPhoneField extends StatelessWidget {
  final String labelText;
  final String initialCountryCode;
  final void Function(String)? onChanged;

  const CustomPhoneField({
    Key? key,
    this.labelText = 'Phone Number',
    this.initialCountryCode = 'PK',
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
    cursorColor: blackColor,
      decoration: InputDecoration(
       labelStyle: TextStyle(color: blackColor), // Change to your desired color
        labelText: labelText,
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        counterText: '', // Hides the counter
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
      ),
      dropdownDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      initialCountryCode: initialCountryCode,
      onChanged: (phone) {
        if (onChanged != null) {
          onChanged!(phone.completeNumber);
        }
      },
    );
  }
}
