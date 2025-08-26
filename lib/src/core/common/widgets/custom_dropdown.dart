
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class CustomDropdownField extends StatefulWidget {
  final String? initialValue;
  final List<String> items;
  final String label;
  final String hint;
  bool? isIconRequired;
  final void Function(String?) onChanged;
  final String? Function(String?) validator;

   CustomDropdownField({
    super.key,
    required this.initialValue,
    required this.items,
    required this.label,
    required this.hint,
    this.isIconRequired,
    required this.onChanged,
    required this.validator,
  });

  @override
  State<CustomDropdownField> createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Visibility(
    visible: widget.label.isNotEmpty,
        child:  _buildLabelWithAsterisk(context, widget.label),),
        SizedBox(height: 10.h),
        Container(
          height: 44.h,
          decoration: BoxDecoration(
            color:  blueGreyColor,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: greyColor2, width: 1.w),
          ),
          child: DropdownButtonFormField2<String>(
            isExpanded: true,
            value: selectedValue,
            decoration: InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              contentPadding: EdgeInsets.only(right: 12.w, bottom: 8.h, left: 12.w),
            ),
            iconStyleData: IconStyleData(
              icon: widget.isIconRequired==null? SizedBox(
                height: 15.h,
                width: 15.w,
                child: SvgPicture.asset(
                  'assets/icons/dropdown.svg',
                ),
              ):SizedBox( height: 15.h,
                width: 15.w,),
            ),
            validator: widget.validator,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
              widget.onChanged(value);
            },
            items: widget.items
                .map((item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    ))
                .toList(),
            selectedItemBuilder: (context) => widget.items
                .map((item) => Text(item, style: TextStyle(
    fontFamily: 'Montserrat',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: blackColor),))
                .toList(),
            hint: Text(widget.hint, style: TextStyle(
    fontFamily: 'Montserrat',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: lightBlackColor2),),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 200.h,
              width: 150.w, // null lets the popup take the width of the content
              padding: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabelWithAsterisk(BuildContext context, String label) {
    if (label.contains('*')) {
      final parts = label.split('*');
      return RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(text: parts[0],style: TextStyle(
    fontFamily: 'Montserrat',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: blackColor)),
            TextSpan(text: '*', style: TextStyle(
    fontFamily: 'Montserrat',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: redColor)),
            if (parts.length > 1) TextSpan(text: parts.sublist(1).join('*')),
          ],
        ),
      );
    } else {
      return Text(label);
    }
  }

}
