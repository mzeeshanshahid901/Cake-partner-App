import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/bank_details_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BankDetailsProvider>(context);

    return Scaffold(
      body: BackgroundWithBottomContainer(
        bottomChild: Form(
          key: provider.formKeyBank,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Center(
                child: Text(
                  "BANK\nDETAILS",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Nexa',
                    fontWeight: FontWeight.w800,
                    fontSize: 24.sp,
                    color: blackColor,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              CustomTextField(
                // height: 44.h,
                label: "Bank Account Details",
                hintText: "Bank Name",
                controller: provider.bankNameController,
                validator: (value) => value!.isEmpty ? 'Please enter bank name' : null,
                keyboardType: TextInputType.text,
              ),
              CustomTextField(
                // height: 44.h,
                label: "",
                hintText: "IBAN No",
                controller: provider.ibanController,
                validator: (value) => value!.isEmpty ? 'Please enter IBAN' : null,
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 10.h),
              CustomTextField(
                // height: 44.h,
                label: "",
                hintText: "Branch Code",
                controller: provider.branchCodeController,
                validator: (value) => value!.isEmpty ? 'Please enter branch code' : null,
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 20.h),
Consumer<BankDetailsProvider>(
  builder: (context, provider, child) {
    return ReusableButton(
      text: "Sign Up",
      onPressed: provider.isFormFilled
          ? () {
              if (provider.formKeyBank.currentState!.validate()) {
                Navigator.pushReplacementNamed(
                    context, RoutesName.bottomNavigationBar);
              }
            }
          : null, // Disabled if form not filled
      backgroundColor: provider.isFormFilled ? yellowColor : greyColor,
      textColor: provider.isFormFilled ? whiteColor : greyColor6,
    );
  },
)
,

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
