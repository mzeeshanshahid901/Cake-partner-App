import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CakeSectionBakery extends StatelessWidget {
  final String title;
  const CakeSectionBakery({super.key, required this.title});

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

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:26.0),
                child: Text(title,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: blackColor,
                      fontFamily: "Montserrat",
                    )),
              ),

            ],
          ),
          SizedBox(height: 16.h),
          SizedBox(

            height: 170.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              itemBuilder: (context, index) => Container(
                width: 156.w,
                child: Stack(
                children: [
                  // Flat container with shadow behind
                  Positioned(
                    bottom: 45,
                    child: Container(
                      width: 156.w, // updated width
                      height: 80.h,
                      decoration: BoxDecoration(
                        color: greyColor7,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),

                  // Cake image and text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          alignment: Alignment.center,
                          height: 115.h,
                          width: 130.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            image: DecorationImage(
                              image: AssetImage(cakeImages[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        width: 120.w, // match background width so text is outside container properly
                        child: Text(
                          cakes[index],
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: "Montserrat",
                              color: blackColor,
                              fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              'PKR 2500',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  fontFamily: "Montserrat",
                                  color: pinkColor,
                                  fontWeight: FontWeight.w600
                              ),
                              textAlign: TextAlign.start,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          Container(
                            height: 16.h,
                            width: 16.w,
                            decoration: BoxDecoration(
                                color: yellowColor,
                                borderRadius: BorderRadius.circular(4.r)
                            ),
                            child: Icon(Icons.add,size: 14.sp,color: whiteColor,),
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),),
              separatorBuilder: (_, __) => SizedBox(width: 10.w),
              itemCount: cakes.length,
            ),
          ),
        ],
      ),
    );
  }
}
