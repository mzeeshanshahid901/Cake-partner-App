import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routes/routes_name.dart';
import '../../BakeyDetails/ProductDetails/View/ProdctDetails.dart';

class CakesSection extends StatelessWidget {
  final String title;
  const CakesSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final cakes = [
      "Chocolate Cake",
      "Vanilla Cake",
      "Strawberry Cake",
      "Red Velvet",
      "Black Forest"
    ];

    final cakeImages = [
      "assets/images/cake.png",
      "assets/images/cake2.png",
      "assets/images/cake.png",
      "assets/images/cake2.png",
      "assets/images/cake.png",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: blackColor,
                    fontFamily: "Montserrat",
                  )),
              const Text("See all",
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: "Montserrat",
                  )),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 130.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            itemBuilder: (context, index) => GestureDetector(
              onTap: (){
                Navigator.pushNamed(
                  context,
                  RoutesName.ProductDetailsScreen,
                );
              },
              child: Stack(
                children: [
                  // Flat container with shadow behind
                  Positioned(
                    bottom: 40,
                    child: Container(
                      width: 120.w, // updated width
                      height: 56.h,
                      decoration: BoxDecoration(
                        color: greyColor7,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),

                  // Cake image and text
                  Column(
                    children: [
                      Container(
                        height: 80.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          image: DecorationImage(
                            image: AssetImage(cakeImages[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 7.h),
                      Container(
                        width: 120.w, // match background width so text is outside container properly
                        child: Text(
                          cakes[index],
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: "Nexa",
                              color: blackColor,
                              fontWeight: FontWeight.w500
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemCount: cakes.length,
          ),
        ),
      ],
    );
  }
}
