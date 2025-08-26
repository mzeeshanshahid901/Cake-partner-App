import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/bakey_reviews.dart';
import '../Widgets/ProdcutReviewScreen.dart';
import '../Widgets/detail_tab.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int selectedIndex = 0;
  int tabsSelectedIndex = 0;

  // Replace these with your own image asset paths
  final List<String> productImages = [
    "assets/images/cake.png",
    "assets/images/cake1.png",
    "assets/images/cake2.png",
    "assets/images/cake.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        leading: Icon(Icons.arrow_back, color: Colors.black),
        backgroundColor: whiteColor,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [

          SizedBox(height: 69.h,),
          // Main product image
          Center(
            child: Image.asset(
              productImages[selectedIndex],
              fit: BoxFit.contain,
              height: 241.h,
              width: 241.w,
            ),
          ),
          const SizedBox(height: 16),

          // Thumbnails
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(productImages.length, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  height: 70.h,
                  width: 70.w,
                  padding: const EdgeInsets.all(7),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: selectedIndex == index
                          ? pinkColor
                          : blueGreyColor,
                      width: 4,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    productImages[index],
                    width: 60,
                    height: 60,
                  ),
                ),
              );
            }),
          ),

           SizedBox(height: 24.h),

          /// ---------- Tabs ----------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Positioned(
              bottom: 0,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        tabsSelectedIndex=0;
                      });
                    },
                    child: Container(
                      height: 38.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        color: tabsSelectedIndex == 1
                            ? Colors.transparent
                            : Colors.transparent,

                        border: Border(
                          bottom: BorderSide(
                            color: tabsSelectedIndex == 2 ? CpGoldColor : CPGreyBorder, // active/inactive border
                            width: 2.0, // thickness of the border
                          ),
                        ),
                        // borderRadius: BorderRadius.only(
                        //   topLeft: Radius.circular(8.r),
                        //   topRight: Radius.circular(8.r),
                        // ),
                      ),
                      child: Center(
                        child: Text(
                          'Details',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Montserrat",
                            color: tabsSelectedIndex == 0
                                ? blackColor
                                : blackColor // active/inactive color
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 13.w),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        tabsSelectedIndex=1;
                      });
                    },
                    child: Container(
                      height: 38.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        color: tabsSelectedIndex == 1
                            ? Colors.transparent
                            : Colors.transparent,

                        border: Border(
                          bottom: BorderSide(
                            color: tabsSelectedIndex == 1 ? CpGoldColor : CPGreyBorder, // active/inactive border
                            width: 2.w, // thickness of the border
                          ),
                        ),
                        // borderRadius: BorderRadius.only(
                        //   topLeft: Radius.circular(8.r),
                        //   topRight: Radius.circular(8.r),
                        // ),
                      ),
                      child: Center(
                        child: Text(
                          'Reviews',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Montserrat",
                            color: tabsSelectedIndex == 1
                                ? blackColor
                                : blackColor // active/inactive color
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: IndexedStack(
              index: tabsSelectedIndex,
              children: [
                 ProductDetailsTab(),
                Prodcutreviewscreen()
              ],
            ),
          )








        ],
      ),
    );
  }
}
