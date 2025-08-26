import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/notifications/view_model/notification_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = context.watch<NotificationProvider>().notifications;

    return Scaffold(
      backgroundColor: lightWhiteColor,
      appBar: CustomAppBar(
  title: "Notifications",
  backgroundColor: lightWhiteColor,
  leadingPath:  "assets/icons/back.svg",
),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 30.w,vertical: 12.h),
        child: Column(
          children: [
            Expanded(
               child: AnimationLimiter(
  child: ListView.builder(
    padding: EdgeInsets.zero,
    itemCount: notifications.length,
    physics: const BouncingScrollPhysics(),
    itemBuilder: (context, index) {
      final notification = notifications[index];

      return AnimationConfiguration.staggeredList(
        position: index,
        duration: const Duration(milliseconds: 600),
        delay: const Duration(milliseconds: 100), // Delay between each item
        child: SlideAnimation(
          verticalOffset: 50.0,
          horizontalOffset: -50.0,
          curve: Curves.easeOutCubic,
          child: FadeInAnimation(
            child: Padding(
              padding: EdgeInsets.only(bottom: 18.h),
              child: Container(
                width: double.infinity,
                height: 54.h,
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x0A000000),
                      blurRadius: 48.w,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18.r,
                      backgroundColor: greyColor4,
                    ),
                    SizedBox(width: 15.w),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notification.message,
                          style: TextStyle(
    fontFamily: 'Montserrat',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: blackColor2,
                          ),
                        ),
                        Text(
                          notification.time,
                          style: TextStyle(
    fontFamily: 'Montserrat',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                            color: greyColor5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  ),
),
  ),
          ],
        ),
      ),
    );
  }
}
