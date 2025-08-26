import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor2,
      body: SafeArea(
        child: Column(
          children: [
            /// 🔹 Header (Back + Title)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: blackColor, size: 32.sp),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Text(
                    "Terms and Conditions",
                    style: TextStyle(
                      fontFamily: "Montserrat",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: blackColor,
                    ),
                  ),
                ],
              ),
            ),

            /// 🔹 Body Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Welcome Title
                      Text(
                        "Welcome to Cake Partner!",
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: pinkColor,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      /// Section 1
                      _buildSection(
                        "1. Registration & Eligibility",
                        [
                          "You must provide accurate information during signup.",
                          "You must comply with local health, safety, and food regulations.",
                          "Cake Partner reserves the right to approve or reject any registration.",
                        ],
                      ),

                      /// Section 2
                      _buildSection(
                        "2. Product Listings",
                        [
                          "All cakes and items must include clear photos, prices, and descriptions.",
                          "Items must be made fresh and match the descriptions provided.",
                          "You are responsible for updating availability and pricing.",
                        ],
                      ),

                      /// Section 3
                      _buildSection(
                        "3. Order Management",
                        [
                          "Accept or reject orders within the given time window.",
                          "Once accepted, orders must be fulfilled on time.",
                          "Repeated cancellations or delays may result in suspension.",
                        ],
                      ),

                      /// Section 4
                      _buildSection(
                        "4. Payments & Commissions",
                        [
                          "Cake Partner takes a commission (%) per successful order (as agreed).",
                          "Payouts will be processed [weekly/bi-weekly/monthly] to your registered account.",
                          "Any disputes regarding payments must be reported within 7 days.",
                        ],
                      ),

                      /// Section 5
                      _buildSection(
                        "5. Hygiene & Quality Assurance",
                        [
                          "You must follow strict hygiene and safety standards.",
                        ],
                      ),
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

  /// 🔹 Custom Section Builder
  Widget _buildSection(String title, List<String> points) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: blackColor,
            ),
          ),
          SizedBox(height: 6.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: points.map((point) {
              return Padding(
                padding: EdgeInsets.only(top: 4.h,left: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "•  ",
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: blackColor,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        point,
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 14.sp,
                          color: blackColor,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
