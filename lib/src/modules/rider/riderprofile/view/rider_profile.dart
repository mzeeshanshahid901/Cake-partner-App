import 'package:cake_partner_app/src/modules/rider/ridersupport/view/faq_account.dart';
import 'package:cake_partner_app/src/modules/rider/ridersupport/view/rider_support.dart';
import 'package:cake_partner_app/src/modules/rider/ridersupport/view/terms&Conditions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/contsants/image_constant.dart';
import '../../../../core/routes/routes_name.dart';
import '../../rideredit/view/edit_rider.dart';

class RiderProfile extends StatelessWidget {
  const RiderProfile({super.key});

  final List<Map<String, String>> _menuItems = const [
    {"icon": ImageConstant.userIcon, "title": "Edit Profile"},
    {"icon": ImageConstant.supportIcon, "title": "Support"},
    {"icon": ImageConstant.faqIcon, "title": "FAQ"},
    {"icon": ImageConstant.termIcon, "title": "Terms and Conditions"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor2, // whole screen light pink
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Header Section (White)
            Container(
              height: 100.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(8.r),
                  bottomLeft: Radius.circular(8.r),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(ImageConstant.userIcon),
                    SizedBox(width: 8.w),
                    Text(
                      "Account",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Profile Card (sits directly on pink background)
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  // Avatar
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: yellowColor, width: 2.w),
                        ),
                        child: CircleAvatar(
                          radius: 45.r,
                          backgroundImage: AssetImage(ImageConstant.manIcon),
                        ),
                      ),
                      Positioned(
                        bottom: 7.h,
                        child: SvgPicture.asset(
                          ImageConstant.cameraIcon,
                          width: 15.w,
                          height: 14.h,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 12.w),

                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(ImageConstant.userIcon,color: pinkColor,
                            width: 22.w,
                              height: 22.h,
                            ),SizedBox(width: 4.w,),
                            Text(
                              "Partner Alex",
                              style: TextStyle(
                                fontFamily: "Montserrat",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                                color: blackColor,
                              ),
                            ),
                            Spacer(),
                            Container(
                              width: 65.w,
                              height: 27.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: whiteColor
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [

                                  Text(
                                    "4.9",
                                    style: TextStyle(
                                      fontFamily: "Montserrat",
                                      fontSize: 14.sp,
                                      color: blackColor,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),

                                  Icon(Icons.star, color: pinkColor, size: 17.sp),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            SvgPicture.asset(ImageConstant.callIcon,
                            width: 22.w,
                              height: 22.h,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              "+92 312 345 6789",
                              style: TextStyle(
                                fontFamily: "Montserrat",
                                fontSize: 14.sp,
                                color: blackColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            Icon(Icons.email_outlined, size: 22.sp, color: pinkColor),
                            SizedBox(width: 6.w),
                            Text(
                              "loremipsum@gmail.com",
                              style: TextStyle(
                                fontFamily: "Montserrat",
                                fontSize: 14.sp,
                                color: blackColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Animated Options List (Pink background behind it)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      AnimationLimiter(
                        child: Column(
                          children: List.generate(_menuItems.length, (index) {
                            final item = _menuItems[index];
                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 500),
                              child: SlideAnimation(
                                horizontalOffset: 50.0,
                                child: FadeInAnimation(
                                  child: Padding(
                                    padding: EdgeInsets.only(bottom: 12.h),
                                    child: _buildProfileOption(
                                      context,
                                      icon: item['icon']!,
                                      title: item['title']!,
                                      onTap: () {
                                        switch (index) {
                                          case 0:
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => EditRider()),
                                            );
                                            break;
                                          case 1:
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => SupportScreen()),
                                            );
                                            break;
                                          case 2:
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => FAQScreen()),
                                            );
                                            break;
                                          case 3:
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => TermsAndConditionsScreen()),
                                            );
                                            break;
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Logout Button
                      ReusableButton(
                        prefixIconPth: "assets/icons/logout.svg",
                        text: "Log Out",
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            RoutesName.welcomeView,
                                (route) => false,
                          );
                        },
                        backgroundColor: yellowColor,
                        textColor: whiteColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
      BuildContext context, {
        required String icon,
        required String title,
        required VoidCallback onTap,
      }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      elevation: 1,
      child: ListTile(
        onTap: onTap,
        leading: SvgPicture.asset(
          icon,
          height: 24.h,
          width: 24.w,
          colorFilter: ColorFilter.mode(pinkColor, BlendMode.srcIn),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: blackColor,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16.sp,
          color: yellowColor,
        ),
      ),
    );
  }
}
