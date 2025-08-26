import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/rider/auth/view/models/rider_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class RiderHeader extends StatelessWidget {
  final RiderModel rider;

  const RiderHeader({super.key, required this.rider});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 239.h,
      width: double.infinity,
      decoration: BoxDecoration(color: lightPinkColor),
      child: Padding(
        padding: EdgeInsets.only(
          top: 60.h,
          left: 25.w,
          right: 25.w,
          bottom: 10.h,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 500),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 30.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          height: 44.h,
                          width: 44.w,
                          child: Image.asset(
                            rider.profileImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rider.name,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w800,
                                fontSize: 18.sp,
                                color: blackColor,
                              ),
                            ),
                            Text(
                              rider.id,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                color: blackColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "Your Earnings",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w800,
                        fontSize: 18.sp,
                        color: whiteColor,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "PKR ${rider.earnings}",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w700,
                        fontSize: 22.sp,
                        color: blackColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Image.asset(
      "assets/images/rider2.png",
      fit: BoxFit.contain,
    ),
          ],
        ),
      ),
    );
  }
}
