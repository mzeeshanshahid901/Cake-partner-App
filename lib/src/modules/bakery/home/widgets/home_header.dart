import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class BakeryDashboardHeader extends StatelessWidget {
  const BakeryDashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: Container(
        height: 238.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(30.r),
            bottomLeft: Radius.circular(30.r),
          ),
          image: const DecorationImage(
            image: AssetImage("assets/images/background2.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          width: double.infinity,
          height: 238.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(30.r),
              bottomLeft: Radius.circular(30.r),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color.fromARGB(255, 235, 144, 191).withOpacity(0.9),
                pinkColor,
              ],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 30.w, right: 30.w, top: 60.h, bottom: 25.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 500),
                childAnimationBuilder: (widget) => SlideAnimation(
                  horizontalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  // Top Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Welcome to",
                              style: TextStyle(
    fontFamily: 'Montserrat',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: blackColor)),
                          Text("ABC Bakeshop",
                              style: TextStyle(
    fontFamily: 'Montserrat',
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: blackColor)),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RoutesName.notificationScreen);
                        },
                        child: Container(
                          height: 44.h,
                          width: 44.w,
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Center(
                            child: SvgPicture.asset("assets/icons/notification.svg"),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Bottom Row
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        flex: 7,
                        child: Container(
                          height: 78.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: lightPinkColor2.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Total Earning",
                                    style: TextStyle(
    fontFamily: 'Montserrat',
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w800,
                                        color: blackColor)),
                                Text("Rs. 10,000",
                                    style: TextStyle(
    fontFamily: 'Montserrat',
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        color: blackColor)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Flexible(
                        flex: 3,
                        child: Container(
                          height: 78.h,
                          decoration: BoxDecoration(
                            color: lightPinkColor2.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Total Orders",
                                    style: TextStyle(
    fontFamily: 'Montserrat',
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w800,
                                        color: blackColor)),
                                Text("48",
                                    style: TextStyle(
    fontFamily: 'Montserrat',
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        color: blackColor)),
                              ],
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
        ),
      ),
    );
  }
}
