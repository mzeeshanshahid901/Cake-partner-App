import 'dart:ffi';

import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/customer/BakeyDetails/widgets/category_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../widgets/RatingWidgetScreen.dart';
import '../../widgets/bakery_review_card.dart';

// Dummy data list
final List<ReviewModel> reviews = [
  ReviewModel(
    name: "Courtney Henry",
    imageUrl:
    "https://randomuser.me/api/portraits/women/44.jpg",
    rating: 5,
    timeAgo: "2 mins ago",
    comment:
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s. ",
  ),
  ReviewModel(
    name: "Cameron Williamson",
    imageUrl:
    "https://randomuser.me/api/portraits/men/32.jpg",
    rating: 4,
    timeAgo: "2 mins ago",
    comment:
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s. ",
  ),
  ReviewModel(
    name: "Courtney Henry",
    imageUrl:
    "https://randomuser.me/api/portraits/women/44.jpg",
    rating: 5,
    timeAgo: "2 mins ago",
    comment:
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s. ",
  ),
  ReviewModel(
    name: "Cameron Williamson",
    imageUrl:
    "https://randomuser.me/api/portraits/men/32.jpg",
    rating: 4,
    timeAgo: "2 mins ago",
    comment:
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s. ",
  ),
];

class Prodcutreviewscreen extends StatelessWidget {
  Prodcutreviewscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: whiteColor,
      padding: EdgeInsets.only(left: 24.w,right:24.w, top: 26.h),
      height: double.infinity,
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            RatingWidget(
              averageRating: 4.0,
              totalReviews: 52,
              ratingCounts: {
                5: 35,
                4: 25,
                3: 15,
                2: 5,
                1: 2,
              },
            ),

            SizedBox(height: 26.h,),

            Padding(
              padding: EdgeInsets.all(0.w),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: reviews.length,
                shrinkWrap: true, // 👈 tells ListView to fit its content
                physics: NeverScrollableScrollPhysics(), // 👈 disables inner scrolling
                itemBuilder: (context, index) {
                  return ReviewCard(review: reviews[index]);
                },
              ),
            ),
            
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.customerreview);
              },
              child: Container(
                height: 50.h,
                width: 327.w,
                margin: EdgeInsets.only(left: 8.w,right: 8.w, bottom: 16),
                decoration: BoxDecoration(
                  color: yellowColor,
                  borderRadius: BorderRadius.circular(16.r)
                ),
                child: Center(child: Text('Write Review',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      color: whiteColor,
                      fontFamily: 'Montserrat'
                  ),)),
              ),
            )




          ],
        ),
      ),
    );
  }
}

