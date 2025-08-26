import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../addtocart/customer Cart/widgets/cart_item.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: whiteColor,
          elevation: 0,
          leading: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: IconButton(
              icon: SvgPicture.asset(
                ImageConstant.backIcon,
                color: blackColor,
                width: 32.w,
                height: 32.h,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          title: Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: Text(
              "Checkout",
              style: TextStyle(
                color: blackColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Address Section
            Text(
              "Address",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: greyColor3,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    ImageConstant.locationIcon,
                    width: 24.w,
                    height: 24.h,
                    color: pinkColor,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      "201/D, Abc city, Near Def town,\nProvince 400069",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontFamily: 'Montserrat',
                        color: blackColor,
                      ),
                    ),
                  ),
                  Icon(Icons.edit, color: blackColor, size: 18.sp),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Divider(color: greyColor4, thickness: 1),
            SizedBox(height: 16.h),

            /// Order List
            Text(
              "Order List",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
              ),
            ),
            SizedBox(height: 10.h),

            Expanded(
              child: ListView(
                children: [
                  CartItemWidget(
                    image: "assets/images/cakes.png",
                    title: "Chocolate Cake",
                    bakery: "Layers Bakeshop",
                    price: 2500,
                    quantity: 1,
                    onViewDetails: () {},
                  ),
                  CartItemWidget(
                    image: "assets/images/cakes.png",
                    title: "Chocolate Cake",
                    bakery: "Tehzeeb Bakery",
                    price: 2500,
                    quantity: 1,
                    onViewDetails: () {},
                  ),
                ],
              ),
            ),

            /// Pay Now Button
            SizedBox(height: 20.h),
            ReusableButton(
              text: "Pay Now",
              onPressed: () {
               Navigator.pushNamed(context, RoutesName.customerpayment);
              },
              backgroundColor: yellowColor,
              textColor: whiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
