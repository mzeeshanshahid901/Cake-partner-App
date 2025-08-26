import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/contsants/colors.dart';
import '../widgets/cart_item.dart';
import '../widgets/order_summary.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _openOrderSummary(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => const OrderSummaryWidget(),
    );
  }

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
              "Cart",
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
      body: Container(
        color: whiteColor,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            CartItemWidget(
              image: "assets/images/cakes.png",
              title: "Chocolate Cake",
              bakery: "Tehzeeb Bakery",
              price: 2500,
              quantity: 1,
              onViewDetails: () => _openOrderSummary(context), // 🔹 handle here
            ),
            CartItemWidget(
              image: "assets/images/cakes.png",
              title: "Strawberry Cake",
              bakery: "Layers Bakery",
              price: 3000,
              quantity: 1,
              onViewDetails: () => _openOrderSummary(context),
            ),
          ],
        ),
      ),
    );
  }
}
