import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ["Cake", "Cup Cake", "Brownies", "Pastry", "Donut"];
    final icons = [
      "assets/images/cake1.png",
      "assets/images/cupcake.png",
      "assets/images/brownie.png",
      "assets/images/pastry.png",
      "assets/images/donut.png",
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
                "Category",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Nexa",
                ),
              ),
              const Text("See all"),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 80.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 25.w),
            itemBuilder: (context, index) => Column(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    image: DecorationImage(
                      image: AssetImage(icons[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  categories[index],
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: "Nexa",
                  ),
                ),
              ],
            ),
            separatorBuilder: (_, __) => SizedBox(width: 25.w),
            itemCount: categories.length,
          ),
        ),
      ],
    );
  }
}
