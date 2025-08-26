import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/Filter_tab_section.dart';
import '../widgets/banner_section.dart';
import '../widgets/cake_section.dart';
import '../widgets/category_section.dart';
import '../widgets/explore_bakries_section.dart';
import '../widgets/home_header.dart';
import '../widgets/top_bakries_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 🔹 Close keyboard when tapping anywhere
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // 🔹 Fixed header (not scrollable)
              const HomeAppBar(),

              // 🔹 Scrollable content below header
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 15.h),
                      const BannerSection(),
                      SizedBox(height: 20.h),
                      const CategorySection(),
                      SizedBox(height: 20.h),

                      // 🔹 Bakery Filter Tabs
                      const FilterTabSection(),
                      SizedBox(height: 20.h),

                      // 🔹 Top Bakeries Section
                      const TopBakeriesSection(title: "Top Bakeries"),
                      SizedBox(height: 20.h),

                      // 🔹 Explore Bakeries Section (middle)
                      const ExploreBakeriesSection(title: 'Top Bakries',),
                      SizedBox(height: 20.h),

                      // 🔹 Anniversary Cakes Section
                      const CakesSection(title: "Anniversary Cakes"),
                      SizedBox(height: 20.h),

                      // 🔹 Birthday Cakes Section
                      const CakesSection(title: "Birthday Cakes"),
                      SizedBox(height: 20.h),

                      // 🔹 Explore Bakeries Section (at the end)
                      const ExploreBakeriesSection(title:'Explore Bakries'),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
