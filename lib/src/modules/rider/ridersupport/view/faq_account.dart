import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';

import '../../../../core/contsants/image_constant.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor2, // 🔹 Same as RiderProfile background
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back button (aligned left)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: blackColor, size: 32.sp),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),

                  // Centered title
                  Text(
                    'FAQs',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: blackColor,
                    ),
                  ),
                ],
              ),
            ),
            // 🔹 FAQ Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Customer Section
                      Text(
                        "Customer",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: pinkColor,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      _buildFaqTile("How can I check my order status?"),
                      _buildFaqTile("I received the wrong or damaged cake. What should I do?"),
                      _buildFaqTile("Payment was made but order not confirmed."),
                      _buildFaqTile("How long does delivery take?"),

                      SizedBox(height: 8.h),

                      // Bakery Partner Section
                      Text(
                        "Bakery Partner",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: pinkColor,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _buildFaqTile("How do I update my menu or prices?"),
                      _buildFaqTile("How do I pause receiving orders?"),
                      _buildFaqTile("When will I get paid?"),
                      _buildFaqTile("How can I cancel an order?"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Custom FAQ Tile with Black Border + Grey Background
  Widget _buildFaqTile(String question) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: greyColor3, // inside grey
        border: Border.all(color: blackColor, width: 0.5), // border black
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
        iconColor: blackColor,
        collapsedIconColor: blackColor,
        title: Text(
          question,
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: blackColor,
          ),
        ),
        trailing: SvgPicture.asset(ImageConstant.addIcon),
        children: [
          Text(
            "This is the answer to the question. You can replace it with the actual content.",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 13.sp,
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
