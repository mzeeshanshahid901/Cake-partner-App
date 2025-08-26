import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BakeryLocationCard extends StatelessWidget {
  final OrderModel order;
  final Widget action;

  const BakeryLocationCard({
    super.key,
    required this.order,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
              Row(
                children: [
                  SvgPicture.asset(
                    "assets/icons/profile.svg",
                    height: 26.h,
                    width: 26.w,
                    colorFilter: ColorFilter.mode(lightPinkColor, BlendMode.srcIn),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    order.bakeryName,
                    style: TextStyle(
    fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                      color: blackColor3,
                    ),
                  ),
                  
                ],
              ),
              SizedBox(height: 15.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset("assets/icons/bakAdress.svg"),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bakery",
                          style: TextStyle(
    fontFamily: 'Montserrat',
                            color: blackColor3,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(
                          width: 200.w,
                          child: Text(
                            order.bakeryAddress,
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: blackColor3,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _iconCircle("assets/icons/msg.svg"),
                  SizedBox(width: 10.w),
                  _iconCircle("assets/icons/call.svg"),
                ],
              ),
    SizedBox(height: 20.h),
              action,
            ],
          ),
        ),
      ],
    );
  }

  Widget _iconCircle(String path) => Container(
        height: 27.h,
        width: 27.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: extralightPinkColor,
        ),
        child: Center(child: SvgPicture.asset(path)),
      );

}

