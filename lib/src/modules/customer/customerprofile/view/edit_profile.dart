import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/common/widgets/custom_edit_textfield.dart';

class CustomerEditProfileScreen extends StatefulWidget {
  const CustomerEditProfileScreen({super.key});

  @override
  State<CustomerEditProfileScreen> createState() => _CustomerEditProfileScreenState();
}

class _CustomerEditProfileScreenState extends State<CustomerEditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController(text: "Ahmad Ali");
  final phoneController = TextEditingController(text: "+92 312 345 6789");
  final emailController = TextEditingController(text: "ahmadali@gmail.com");

  bool isPhoneValid = true;
  bool isEmailValid = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Header with Back + Name
          Padding(
            padding: EdgeInsets.only(
              top: 60.h,
              left: 25.w,
              right: 25.w,
              bottom: 20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Back Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: SvgPicture.asset(
                    "assets/icons/back.svg",
                    height: 32.h,
                    width: 32.w,
                    colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                  ),
                ),
                SizedBox(height: 20.h),

                /// User Name
                Text(
                  "Ahmad Ali",
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: lightBlackColor2,
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 Body with floating profile picture
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                /// White container
                Padding(
                  padding:  EdgeInsets.only(top:55.h),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: lightWhiteColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25.r),
                        topRight: Radius.circular(25.r),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 25.w),
                    child: Form(
                      key: _formKey,
                      onChanged: () {
                        setState(() {
                          isPhoneValid = RegExp(r'^\+92\s[0-9]{3}\s[0-9]{3}\s[0-9]{4}$')
                              .hasMatch(phoneController.text);
                          isEmailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(emailController.text);
                        });
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 50.h), // space for profile pic overlap
                          CustomEditTextField(
                            label: "Name",
                            controller: nameController,
                          ),
                          SizedBox(height: 10.h),
                          CustomEditTextField(
                            label: "Phone No",
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            isValid: isPhoneValid,
                          ),
                          SizedBox(height: 10.h),
                          CustomEditTextField(
                            label: "Email",
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            isValid: isEmailValid,
                          ),
                          const Spacer(),

                          /// Save Button
                          ReusableButton(
                            text: "Save",
                            backgroundColor: yellowColor,
                            textColor: whiteColor,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Profile Updated Successfully")),
                                );
                                Navigator.pop(context);
                              }
                            },
                          ),
                          SizedBox(height:20.h),
                        ],
                      ),
                    ),
                  ),
                ),

                /// Floating Profile Picture
                Positioned(
                  top: -20.h, // overlaps pink and white section
                  right: 20.w,
                  child: Container(
                    height: 118.h,
                    width: 118.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(color: whiteColor, width: 8.h),
                    ),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(9.r),
                          child: Image.asset(
                            "assets/images/man2.png",
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                        Container(
                          color: Colors.black.withOpacity(0.4),
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.camera_alt,
                                    color: Colors.white, size: 14),
                                SizedBox(width: 3.w),
                                const Text(
                                  "Upload",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
