import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/common/widgets/custom_button.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: whiteColor,
          elevation: 0,
          leading: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: IconButton(
              icon: SvgPicture.asset(
                ImageConstant.backIcon,
                color: blackColor,
                width: 32.w,
                height: 32.h,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          title: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: Text(
              "Order Tracking",
              style: TextStyle(
                color: blackColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20), // ✅ updated uniform padding
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15.h),
          
              /// Order ID
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Order ID : 4544882266",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w600,
                      color: blackColor,
                    ),
                  ),
                  Text(
                    "Today",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w500,
                      color: blackColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50.h),
          
              /// Timeline (Centered)
              Center(
                child: SizedBox(
                  width: 207.w,
                  height: 257.h,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTimelineItem("04:30pm", "Confirmed", true, true),
                      _buildTimelineItem("04:38pm", "Processing", true, true),
                      _buildTimelineItem("04:42pm", "On the way", true, true, isCurrent: true),
                      _buildTimelineItem("04:46pm", "Delivered", false, false),
                    ],
                  ),
                ),
              ),
          
              SizedBox(height: 40.h),
          
              /// Review Button
              Center(
                child: SizedBox(
                  width: 327.w,
                  height: 38.h,
                  child: ReusableButton(
                    text: "Review",
                    onPressed: () {
                      // Review action
                    },
                    backgroundColor: yellowColor,
                    textColor: whiteColor,
                  ),
                ),
              ),
          
              SizedBox(height: 40.h),
          
              /// Partner Info Card
              Center(
                child: Container(
                  width: 315.w,
                  height: 186.h,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          /// Partner Image
                          Container(
                            width: 64.w,
                            height: 64.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: const DecorationImage(
                                image: AssetImage("assets/images/man2.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
          
                          /// Partner Info
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Partner Alex",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Montserrat',
                                  color: blackColor,
                                ),
                              ),
                              Text(
                                "25 minutes on the way",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Montserrat',
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
          
                      SizedBox(height: 16.h),
          
                      /// Call Button
                      SizedBox(
                        width: 285.w,
                        height: 46.h,
                        child: ReusableButton(
                          text: "Call",
                          onPressed: () {
                            // Call action
                          },
                          backgroundColor: yellowColor,
                          textColor: whiteColor,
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
    );
  }

  /// Timeline Item Widget (Centered)
  Widget _buildTimelineItem(
      String time, String title, bool isCompleted, bool hasLine,
      {bool isCurrent = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Time
        SizedBox(
          width: 60.w,
          child: Text(
            time,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 12.sp,
              fontFamily: 'Montserrat',
              color: isCompleted || isCurrent ? blackColor : greyColor5,
            ),
          ),
        ),

        SizedBox(width: 20.w),

        /// Timeline Dot + Line
        Column(
          children: [
            Container(
              width: 15.w,
              height: 15.w,
              decoration: BoxDecoration(
                color: isCurrent
                    ? yellowColor
                    : (isCompleted ? pinkColor : Colors.grey.shade300),
                shape: BoxShape.circle,
              ),
              child: isCompleted || isCurrent
                  ? Icon(
                Icons.check,
                size: 8.w,
                color: whiteColor,
              )
                  : null,
            ),
            if (hasLine)
              Container(
                width: 2.w,
                height: 60.h,
                color: isCurrent
                    ? yellowColor
                    : (isCompleted ? pinkColor : yellowColor),
              ),
          ],
        ),

        SizedBox(width: 20.w),

        /// Title
        SizedBox(
          width: 80.w,
          child: Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
                color: isCompleted || isCurrent ? blackColor : greyColor5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
