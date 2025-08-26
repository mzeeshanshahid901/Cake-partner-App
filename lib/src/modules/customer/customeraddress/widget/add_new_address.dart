import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/common/widgets/custom_edit_textfield.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final TextEditingController _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: whiteColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: blackColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Address",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Montserrat',
              color: blackColor,
            ),
          ),
          centerTitle: true,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomEditTextField(
              label: "Address",
              controller: _addressController,
              keyboardType: TextInputType.multiline,
            ),
            const Spacer(),

            /// Save button
            ReusableButton(
              text: "Save",
              onPressed: () {
                if (_addressController.text.isNotEmpty) {
                  Navigator.pop(context, _addressController.text); // ✅ return address back
                }
              },
              backgroundColor: yellowColor,
              textColor: whiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
