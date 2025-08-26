import 'dart:io';

import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_dropdown.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/contsants/image_constant.dart';

class SignUpScreenCustomer extends StatefulWidget {
  const SignUpScreenCustomer({super.key});

  @override
  State<SignUpScreenCustomer> createState() => _SignUpScreenCustomerState();
}

class _SignUpScreenCustomerState extends State<SignUpScreenCustomer> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  String? selectedCity;

  final List<String> cityList = ["Karachi", "Lahore", "Islamabad", "Murree", "Faislabad"];

  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  /// Function to pick image
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _profileImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// Header Row with back button + logo
                Padding(
                  padding: EdgeInsets.only(top: 60.h, bottom: 20.h),
                  child: Row(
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
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: Image.asset(
                          ImageConstant.logopink,
                          height: 100.h,
                          width: 190.w,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Profile Picture Upload Container
                GestureDetector(
                  onTap: _pickImage, // tap anywhere to pick image
                  child: Container(
                    width: 96.w,
                    height: 96.h,
                    margin: EdgeInsets.only(bottom: 30.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: greyColor5,
                      image: DecorationImage(
                        image: _profileImage != null
                            ? FileImage(_profileImage!) as ImageProvider
                            : const AssetImage(ImageConstant.man2Icon),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 18.h,
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(12.r),
                              ),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  ImageConstant.cameraIcon,
                                  width: 12.w,
                                  height: 12.h,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  'Upload',
                                  style: TextStyle(
                                    fontSize: 8.sp,
                                    fontFamily: 'Nexa',
                                    fontWeight: FontWeight.bold,
                                    color: whiteColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                /// Full Name Field
                CustomTextField(
                  label: "Full Name*",
                  hintText: "Enter your full name",
                  controller: fullNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) => value!.isEmpty ? "Please enter your name" : null,
                ),

                /// Phone Field
                CustomTextField(
                  label: "Phone No*",
                  hintText: "+92 312 456 7890",
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) => value!.length < 10 ? "Enter valid phone" : null,
                ),

                /// City Dropdown
                CustomDropdownField(
                  initialValue: selectedCity,
                  items: cityList,
                  label: "City*",
                  hint: "Select City",
                  onChanged: (value) => setState(() => selectedCity = value!),
                  validator: (value) => value == null ? "Please select a city" : null,
                ),
                SizedBox(height: 10.h),

                /// Address Field
                CustomTextField(
                  label: "Address*",
                  hintText: "Enter your address",
                  controller: addressController,
                  keyboardType: TextInputType.streetAddress,
                  validator: (value) => value!.isEmpty ? "Enter address" : null,
                ),

                SizedBox(height: 30.h),

                /// Next Button
                ReusableButton(
                  text: "Next",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushNamed(
                          context, RoutesName.bottomNavigationBarCustomer);
                    }
                  },
                  backgroundColor: yellowColor,
                  textColor: whiteColor,
                ),

                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
