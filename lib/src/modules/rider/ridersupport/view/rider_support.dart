import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/contsants/image_constant.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor2,
      body: SafeArea(
        child: Column(
          children: [

            /// 🔹 Header + Business Info in White Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [

                  /// Header
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          icon: Icon(Icons.arrow_back,
                              color: blackColor, size: 32.sp),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Text(
                        "Support",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: blackColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  /// Business Info
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        ImageConstant.bakeryIcon,
                        width: 48.w,
                        height: 48.w,
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ABC Bakeshop",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: blackColor,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "support@cakepartner.com",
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
                ],
              ),
            ),

            /// 🔹 Chat Section
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                color: lightPinkColor2,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMessage(
                        "Hi Kitsbase, Let me know you need help and you can ask us any questions.",
                        "08:20 AM",
                        isReceived: true,
                      ),
                      SizedBox(height: 16.h),
                      _buildMessage(
                        "How to create a FinX Stock account?",
                        "08:21 AM",
                        isReceived: false,
                      ),
                      SizedBox(height: 16.h),
                      _buildMessage(
                        "Open the FinX Stock app to get started and follow the steps. FinX Stock doesn't charge a fee to create or maintain your FinX Stock account.",
                        "08:22 AM",
                        isReceived: true,
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ),

            /// 🔹 Message Input with Camera
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.camera_alt, color: pinkColor, size: 28.sp),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Write a comment",
                        hintStyle: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 14.sp,
                          color: Colors.grey,
                        ),
                        filled: true,
                        fillColor: greyColor3,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.all(10.w),
                          // keeps it small & aligned
                          child: SvgPicture.asset(
                            ImageConstant.smileIcon,
                            height: 24.h, // fixed small size
                            width: 24.w,
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Custom Message Builder with Avatar
  Widget _buildMessage(String message, String time,
      {required bool isReceived}) {
    return Column(
      crossAxisAlignment:
      isReceived ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment:
          isReceived ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            if (isReceived)
              CircleAvatar(
                radius: 18.r,
                backgroundImage: AssetImage(ImageConstant.bakeryIcon),
              ),
            if (isReceived) SizedBox(width: 8.w),

            /// Message Bubble
            Flexible(
              child: Container(
                width: 240.w,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: isReceived ? greyColor4 : lightPinkColor3,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                    bottomLeft:
                    isReceived ? Radius.zero : Radius.circular(12.r),
                    bottomRight:
                    isReceived ? Radius.circular(12.r) : Radius.zero,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  message,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 14.sp,
                    color: isReceived ? blackColor : Colors.white,
                  ),
                ),
              ),
            ),

            if (!isReceived) SizedBox(width: 8.w),
            if (!isReceived)
              CircleAvatar(
                radius: 18.r,
                backgroundColor: pinkColor,
                child: Icon(Icons.person, color: Colors.white, size: 18.sp),
              ),
          ],
        ),

        /// Time below bubble
        Padding(
          padding: EdgeInsets.only(
              left: isReceived ? 50.w : 0,
              right: isReceived ? 0 : 50.w,
              top: 4.h),
          child: Text(
            time,
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 10.sp,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
