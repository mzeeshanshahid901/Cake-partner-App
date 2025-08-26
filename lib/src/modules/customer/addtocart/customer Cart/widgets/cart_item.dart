import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/common/widgets/custome_small_button.dart';

class CartItemWidget extends StatefulWidget {
  final String image;
  final String title;
  final String bakery;
  final int price;
  final int quantity;
  final VoidCallback onViewDetails;

  const CartItemWidget({
    super.key,
    required this.image,
    required this.title,
    required this.bakery,
    required this.price,
    required this.quantity,
    required this.onViewDetails,
  });

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}
class _CartItemWidgetState extends State<CartItemWidget> {
  late int currentQuantity;
  bool showDelete = false; // <-- Track whether to show delete button

  @override
  void initState() {
    super.initState();
    currentQuantity = widget.quantity;
  }

  void incrementQuantity() {
    setState(() {
      currentQuantity++;
    });
  }

  void decrementQuantity() {
    setState(() {
      if (currentQuantity > 1) currentQuantity--;
    });
  }

  void toggleDeleteVisibility() {
    setState(() {
      showDelete = !showDelete;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: toggleDeleteVisibility, // <-- Long press toggles delete
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              height: 136.h,
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: greyColor3,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Image.asset(
                      widget.image,
                      width: 120.w,
                      height: 120.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: blackColor,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          widget.bakery,
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: blackColor,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "PKR ${widget.price}",
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: blackColor,
                              ),
                            ),
                            Row(
                              children: [
                                InkWell(
                                  onTap: decrementQuantity,
                                  child: Container(
                                    width: 11.w,
                                    height: 11.h,
                                    decoration: BoxDecoration(
                                      color: pinkColor,
                                      borderRadius: BorderRadius.circular(2.r),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "-",
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        color: whiteColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Container(
                                  width: 14.w,
                                  alignment: Alignment.center,
                                  child: Text(
                                    "$currentQuantity",
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                InkWell(
                                  onTap: incrementQuantity,
                                  child: Container(
                                    width: 11.w,
                                    height: 11.h,
                                    decoration: BoxDecoration(
                                      color: pinkColor,
                                      borderRadius: BorderRadius.circular(2.r),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "+",
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        color: whiteColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        Row(
                          children: [
                            CustomeSmallButton(
                              text: "View Details",
                              width: 78.w,
                              height: 24.h,
                              onPressed: widget.onViewDetails,
                              backgroundColor: Colors.white,
                              borderColor: yellowColor,
                              textColor: blackColor,
                              fontSize: 8.sp,
                            ),
                            SizedBox(width: 8.w),
                            CustomeSmallButton(
                              text: "Order Now",
                              width: 76.w,
                              height: 24.h,
                              onPressed: () {},
                              backgroundColor: yellowColor,
                              fontSize: 8.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Show delete container only if long pressed
          if (showDelete)
            Container(
              height: 136.h,
              width: 36.w,
              margin: EdgeInsets.only(left: 8.w, bottom: 12.h),
              decoration: BoxDecoration(
                color: redColor2,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: IconButton(
                  icon: SvgPicture.asset(ImageConstant.deleteIcon),
                  onPressed: () {
                    // Delete logic here
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
