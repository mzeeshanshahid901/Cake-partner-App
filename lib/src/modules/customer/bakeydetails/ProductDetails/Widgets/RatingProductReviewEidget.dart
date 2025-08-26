
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/contsants/colors.dart';


class Ratingproductrevieweidget extends StatelessWidget {
  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingCounts;

  const Ratingproductrevieweidget({
    Key? key,
    required this.averageRating,
    required this.totalReviews,
    required this.ratingCounts,
  }) : super(key: key);

  double _getPercentage(int star) {
    if (totalReviews == 0) return 0;
    return (ratingCounts[star] ?? 0) / totalReviews;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: lightGrayColor,
        //border: Border.all(color: Colors.blueAccent.shade100),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side: Rating distribution
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(5, (index) {
                int star = 5 - index; // Start from 5 stars down to 1
                return Row(
                  children: [
                    Text(
                      "$star ",
                      style:  TextStyle(fontSize: 16.sp, color: CpblueColor),
                    ),
                    const Icon(Icons.star, size: 14, color: CpblueColor),
                    const SizedBox(width: 4),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: _getPercentage(star),
                        backgroundColor: Colors.transparent,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          pinkColorRating,
                        ),
                        minHeight: 6.h,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),

          const SizedBox(width: 16),

          // Right side: Average rating & total reviews
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                  averageRating.toStringAsFixed(1),
                  style:  TextStyle(
                    fontSize: 40.sp,
                    fontWeight: FontWeight.w700,
                    color: lightBlackColor,
                    fontFamily: "Mulish",
                  )
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.0), // 👈 spacing between stars
                    child: Icon(
                      Icons.star,
                      size: 16.sp,
                      color: index < averageRating.round()
                          ? CpblueColor
                          : darkGreyColor4,
                    ),
                  );
                }),
              ),

              const SizedBox(height: 4),
              Text(
                  "$totalReviews Reviews",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: lightBlackColor,
                    fontFamily: "Mulish",
                  )
              ),
            ],
          ),
        ],
      ),
    );
  }
}
