import 'package:cake_partner_app/src/core/common/widgets/custom_searchfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/contsants/colors.dart';
import '../../../../core/contsants/image_constant.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 204.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: lightPinkColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 40.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------- Top Row ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(ImageConstant.locationIcon,color: blackColor,
                    width: 22.w,
                      height: 27.h,
                    ),
                    SizedBox(width: 5.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Current Location",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Nexa",
                            color: blackColor
                          ),
                        ),
                        Text(
                          "Rawalpindi, Punjab",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: blackColor,
                            fontFamily: "Nexa",
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                Container(
                  height: 44.h,
                  width: 44.w,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.notifications_none,
                    size: 24.sp,
                    color: blackColor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            /// ---------- Search Field Row ----------
            Row(
              children: [
                Expanded(
                  child: SearchField(),
                ),
                SizedBox(width: 25.w,),
                Container(
                  height: 45.h,
                  width: 45.w,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.r),
                      topRight: Radius.circular(8.r),
                      bottomRight: Radius.circular(8.r),
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "assets/icons/search.svg",
                      width: 24.w, // smaller size
                      height: 24.h, // smaller size
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
