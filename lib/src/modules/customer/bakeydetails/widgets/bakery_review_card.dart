import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/contsants/colors.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel review;

  const ReviewCard({Key? key, required this.review}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(0.w),
      margin: EdgeInsets.only(bottom: 24.h),
      decoration: BoxDecoration(

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Avatar + Name + Time + Menu
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundImage: NetworkImage(review.imageUrl),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontFamily: 'Montserrat'
                      ),
                    ),
                    Row(
                      children: [
                        // Stars
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(5, (index) {
                            return Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 16.sp,
                                  color: index < review.rating
                                      ? CpblueColor
                                      : Colors.grey.shade300,
                                ),
                                if (index != 4) SizedBox(width: 2.w),
                              ],
                            );
                          }),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          review.timeAgo,
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              fontFamily: 'Montserrat'
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, size: 26.sp, color: lightBlackColor1E),
            ],
          ),

          SizedBox(height: 8.h),

          // Comment text
          Text(
            review.comment,
            style: TextStyle(
              fontWeight: FontWeight.w400,
                fontSize: 13.sp,
                color: lightGrayColor33

            ),
          ),

          SizedBox(height: 24.h),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Divider(
              color: lightgreyColor3,
            ),
          ),
        ],
      ),
    );
  }
}

class ReviewModel {
  final String name;
  final String imageUrl;
  final int rating;
  final String timeAgo;
  final String comment;

  ReviewModel({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.timeAgo,
    required this.comment,
  });
}

