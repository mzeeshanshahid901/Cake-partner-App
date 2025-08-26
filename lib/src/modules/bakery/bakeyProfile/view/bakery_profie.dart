// screens/profile_screen.dart
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/bakeyProfile/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
   ProfileScreen({super.key});
final List<Map<String, String>> _menuItems = [
  {"icon": "assets/icons/profileP.svg", "title": "Profile Info"},
  {"icon": "assets/icons/support.svg", "title": "Support"},
  {"icon": "assets/icons/faq.svg", "title": "FAQ"},
  {"icon": "assets/icons/terms.svg", "title": "Terms and Conditions"},
  {"icon": "assets/icons/password.svg", "title": "Password"},
  {"icon": "assets/icons/reviews.svg", "title": "Reviews"},
];
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;

    return Scaffold(
      backgroundColor: lightPinkColor,

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // height: 200.h,
            child: Padding(
              padding: EdgeInsets.only(
                top: 60.h,
                left: 25.w,
                right: 25.w,
                bottom: 30.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      "assets/icons/back.svg",
                      height: 32.h,
                      width: 32.w,
                      colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: TextStyle(
                        fontFamily: 'Montserrat',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: lightBlackColor2,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      GestureDetector(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.editBakeryProfileScreen);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: blackColor.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(40.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 3.h,
                            ),
                            child: Text(
                              "Edit Profile",
                              style: TextStyle(
                              fontFamily: 'Montserrat',
                                 fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: lightWhiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25.r),
                      topRight: Radius.circular(25.r),
                    ),
                  ),
                   child: ListView(
  physics: BouncingScrollPhysics(),
  padding: EdgeInsets.only(
    top: 16.h,
    left: 25.w,
    right: 25.w,
    bottom: 20.h,
  ),
  children: [
    SizedBox(height: 24.h),

    // 🌀 Animated menu items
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
                  padding:  EdgeInsets.only(bottom: 5.h),
                  child: _buildMenuItem(context, item['icon']!, item['title']!),
                ),
              ),
            ),
          );
        }),
      ),
    ),

    SizedBox(height: 20.h),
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

                Positioned(
                  top: -90.h,
                  right: 25.w,
                  child: Container(
                    height: 118.h,
                    width: 118.w,
                    decoration: BoxDecoration(
                      // color: Colors.amber.shade400,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(color: whiteColor, width: 8.h),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9.r),
                      child: Image.asset(user.profileImage, fit: BoxFit.cover),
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

  Widget _buildMenuItem(BuildContext context, String iconPath, String title) {
    return Card(
      color: whiteColor,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
       elevation: 2, // <-- adds shadow
  shadowColor: blackColor.withValues(alpha: 0.1), // optional
      child: ListTile(
        leading: SvgPicture.asset(iconPath, height: 24.h, width: 24.w),
        title: Text(
          title,
          style: TextStyle(
    fontFamily: 'Montserrat',
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: blackColor4,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: yellowColor, size: 16.h),
        onTap: () {
          // Navigate to respective screen
        },
      ),
    );
  }
}
