import 'dart:ffi';

import 'package:cake_partner_app/src/modules/customer/BakeyDetails/widgets/category_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/common/widgets/custom_searchfield.dart';
import '../../../../core/contsants/colors.dart';
import 'RatingWidgetScreen.dart';
import 'bakery_review_card.dart';
import 'cake_section_bakery.dart';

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

class BakeryReviewsScreen extends StatelessWidget {
   BakeryReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 26.h),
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

            Padding(
              padding: EdgeInsets.all(0.w),
              child: ListView.builder(
                itemCount: reviews.length,
                shrinkWrap: true, // 👈 tells ListView to fit its content
                physics: NeverScrollableScrollPhysics(), // 👈 disables inner scrolling
                itemBuilder: (context, index) {
                  return ReviewCard(review: reviews[index]);
                },
              ),
            ),


          ],
        ),
      ),
    );
  }
}

