import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter_svg/svg.dart';

class ExploreBakeriesSection extends StatelessWidget {
  final String title;   // <-- Add this
  const ExploreBakeriesSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final bakeries = [
      {"image": "assets/images/cakes.png"},
      {"image": "assets/images/cakes.png"},
      {"image": "assets/images/cakes.png"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Montserrat",
                ),
              ),
              Text(
                "See all",
                style: TextStyle(
                  fontSize: 12.sp,
                  color: blackColor,
                  fontFamily: "Montserrat",
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 240.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            itemBuilder: (context, index) => Column(
              children: [
                Stack(
                  children: [
                    // Bakery Image
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12.r),
                        topRight: Radius.circular(12.r),
                      ),
                      child: Image.asset(
                        bakeries[index]["image"]!,
                        fit: BoxFit.cover,
                        width: 310.w,
                        height: 150.h,
                      ),
                    ),

                    // "Most Popular" Tag
                    Positioned(
                      right:0,
                      top: 15.h, // middle side
                      child: Container(
                        width: 70.w,
                        height: 20.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: yellowColor,
                          borderRadius: BorderRadius.only(
                            topLeft:Radius.circular(8.r),
                            bottomLeft:Radius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          "Most Popular",
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: "Montserrat",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Grey container below image
                Stack(
                  children: [
                    Container(
                      width: 310.w,
                      height: 88.h,
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: greyColor7,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12.r),
                          bottomRight: Radius.circular(12.r),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Name of the bakery",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: blackColor,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat",
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              SvgPicture.asset(
                                "assets/icons/location.svg",
                                width: 14.w,
                                height: 14.h,
                                color: yellowColor,
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  "Saidpur road Rawalpindi",
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    color: blackColor,
                                    fontFamily: "Montserrat",
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              SvgPicture.asset(
                                "assets/icons/clock.svg",
                                width: 14.w,
                                height: 14.h,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                "10 am - 12 pm",
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: blackColor,
                                  fontFamily: "Montserrat",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Rating Tag (Top-right of grey container)
                    Positioned(
                      top: 0,
                      right: 10.w,
                      child: Container(
                        width: 27.w,
                        height: 62.h,
                        decoration: BoxDecoration(
                          color: lightPinkColor,
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(8.r),
                            bottomLeft: Radius.circular(8.r),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.star, color: Colors.white, size: 14),
                            SizedBox(height: 4.h),
                            Text(
                              "4.7",
                              style: TextStyle(
                                color: blackColor,
                                fontFamily: 'Nexa',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemCount: bakeries.length,
          ),
        ),
      ],
    );
  }
}
