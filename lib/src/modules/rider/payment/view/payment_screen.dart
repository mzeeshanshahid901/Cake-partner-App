import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:cake_partner_app/src/modules/rider/payment/widgets/order_deleiver_popop.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentScreen extends StatelessWidget {
  final OrderModel order;
  const PaymentScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: CustomAppBar(
        title: "Payment",
        backgroundColor: whiteColor,
        leadingPath: "assets/icons/back.svg",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order summary',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                fontFamily: 'Montserrat',
                color: lightBlackColor2,
              ),
            ),
            SizedBox(height: 15.h),
            Text(
              '#123456789',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                fontFamily: 'Montserrat',
                color: lightBlackColor2,
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Cake:',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Montserrat',
                          color: darkGreyColor2,
                        ),
                      ),
                      Text(
                        '${order.price}',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Montserrat',
                          color: darkGreyColor2,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Cake:',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Montserrat',
                          color: darkGreyColor2,
                        ),
                      ),
                      Text(
                        '${order.price}',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Montserrat',
                          color: darkGreyColor2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total:',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Montserrat',
                    color: lightBlackColor2,
                  ),
                ),
                Text(
                  'PKR 10000',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Montserrat',
                    color: lightBlackColor2,
                  ),
                ),
              ],
            ),
           
            Spacer(),
            ReusableButton(
              text: "Payment",
              radius: 50.r,
              onPressed: (){
               showDialog(
    context: context,
    barrierDismissible: false, 
    builder: (context) => const DeliverySuccessPopup(),
  );
              },
              backgroundColor: yellowColor,
              textColor: whiteColor,
            ),
            SizedBox(height: 50.h,)
          ],
        ),
      ),
    );
  }
}
