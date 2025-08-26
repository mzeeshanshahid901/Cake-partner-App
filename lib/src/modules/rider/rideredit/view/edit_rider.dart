import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_dropdown.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/signup_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/sign_up_rider_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class EditRider extends StatelessWidget {
  final _formKeyRider = GlobalKey<FormState>();

  EditRider({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RiderSignUpProvider>(context);

    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKeyRider,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 60.h,
                    bottom: 30.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset(
                          "assets/icons/back.svg",
                          height: 32.h,
                          width: 32.w,
                          colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                        ),
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          CircleAvatar(
                            radius: 45.r,
                            backgroundImage: AssetImage(ImageConstant.manIcon),
                          ),
                          Positioned(
                            bottom: 7.h,
                            child: SvgPicture.asset(
                              'assets/icons/camera.svg',
                              width: 15.w,
                              height: 14.h,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 32.w), // This creates equal spacing on both sides
                    ],
                  ),
                ),
                CustomTextField(
                  label: "Full Name**",
                  hintText: "Enter Name",
                  controller: provider.riderNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) =>
                  value!.isEmpty ? "Please enter your name" : null,
                ),

                CustomTextField(
                  label: "Email Address**",
                  hintText: "abcbakeshop@gmail.com",
                  controller: provider.riderEmailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                  !value!.contains('@') ? "Enter valid email" : null,
                ),
                // CustomTextField(
                //   label: "Email Address*",
                //   hintText: "abcbakeshop@gmail.com",
                //   controller: provider.riderEmailController,
                //   keyboardType: TextInputType.name,
                //   validator: (value) =>
                //       value!.isEmpty ? "Please enter your email" : null,
                // ),
                CustomTextField(
                  label: "Phone No*",
                  hintText: "+92 312 456 7890",
                  controller: provider.riderPhoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) =>
                  value!.length < 10 ? "Enter valid phone" : null,
                ),
                CustomDropdownField(
                  initialValue: provider.selecteDOB,
                  items: provider.dobList,
                  label: "Date of Birth*",
                  hint: "01-01-1990",
                  onChanged: (value) => provider.setSelectedDOB(value!),
                  validator: (value) => value == null ? "Please select DOB" : null,
                ),
                SizedBox(height: 10.h),
                CustomDropdownField(
                  initialValue: provider.selectedCity,
                  items: provider.cityList,
                  label: "City*",
                  hint: "Select City",
                  onChanged: (value) => provider.setSelectedCity(value!),
                  validator: (value) => value == null ? "Please select a city" : null,
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  label: "Address*",
                  hintText: "Enter Address",
                  controller: provider.addressController,
                  keyboardType: TextInputType.streetAddress,
                  validator: (value) =>
                  value!.isEmpty ? "Enter address" : null,
                ),
                CustomTextField(
                  label: "Vehicle Number Plate*",
                  hintText: "RIL 1234",
                  controller: provider.riderVehicleNoController,
                  keyboardType: TextInputType.text,
                  validator: (value) => null,
                ),

                SizedBox(height: 20.h),
                Consumer<RiderSignUpProvider>(
                  builder: (context, provider, child) {
                    final isFormComplete = provider.riderNameController.text.isNotEmpty &&
                        provider.riderEmailController.text.isNotEmpty &&
                        provider.riderPhoneController.text.isNotEmpty &&
                        provider.addressController.text.isNotEmpty &&
                        provider.selectedCity != null &&
                        provider.selecteDOB != null &&
                        provider.riderVehicleNoController.text.isNotEmpty;

                    return ReusableButton(
                        text: "Next",
                        onPressed: isFormComplete
                            ? () {
                          if (_formKeyRider.currentState!.validate()) {
                            Navigator.pushNamed(
                                context, RoutesName.riderSignUpdocument);
                          }
                        }
                            : null, // Disable if form is incomplete
                        backgroundColor: isFormComplete ? yellowColor : greyColor,
                        textColor: isFormComplete
                            ? whiteColor
                            : greyColor6
                    );
                  },
                ),

                SizedBox(height: 50.h)

              ],
            ),
          ),
        ),
      ),
    );
  }
}
