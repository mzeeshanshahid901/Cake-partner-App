// rider_dashboard_screen.dart
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/order_history_card.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/rider_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/orders/viewmodel/rider_order_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/riderhome/widgets/home_order_card.dart';
import 'package:cake_partner_app/src/modules/rider/riderhome/widgets/rider_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RiderHomeScreenScreen extends StatelessWidget {
  const RiderHomeScreenScreen({super.key});

@override
Widget build(BuildContext context) {
  bool _moreTapped = false;
  int _showMoreIndex = 3;

  return Scaffold(
    backgroundColor: whiteColor,
    body: Column(
      children: [
        // Top pink container
        Consumer<RiderProvider>(
          builder: (context, riderProvider, _) {
            final rider = riderProvider.rider;
            return RiderHeader(rider: rider);
          },
        ),

        SizedBox(height: 20.h),

        // Order list (scrollable content)
        Expanded(
          child: Consumer<OrderProviderRider>(
            builder: (context, orderProvider, _) {
              final orders = orderProvider.orders;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.w),
                child: orders.isEmpty
                    ? SingleChildScrollView(
                        physics: NeverScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            SizedBox(height: 30.h),
                            Image.asset(
                              "assets/images/noOrders.png",
                              height: 279.h,
                              width: double.infinity,
                            ),
                            SizedBox(height: 15.h),
                            Text(
                              "No New Orders",
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                                color: blackColor3,
                              ),
                            ),
                          ],
                        ),
                      )
                    : AnimationLimiter(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          physics: BouncingScrollPhysics(),
                          itemCount: orders.length + 1,
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 15.h),
                                  Text(
                                    "Orders Listing",
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w800,
                                      color: blackColor3,
                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                                ],
                              );
                            }

                            final order = orders[index - 1];

                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 500),
                              child: SlideAnimation(
                                verticalOffset: 50.0,
                                child: FadeInAnimation(
                                  child: Padding(
                                    padding:  EdgeInsets.only(bottom: 15.h),
                                    child: RiderOrderItemCard(
                                      deliveryAddress: order.deliveryAddress,
                                      orderId: order.id,
                                      customerName: order.bakeryName,
                                      addressTitle: "Bakery Address",
                                      address: order.bakeryAddress,
                                      images: order.productImages,
                                      scrollController: ScrollController(),
                                      moreTapped: _moreTapped,
                                      showMoreIndex: _showMoreIndex,
                                      action: Row(
                                        children: [
                                          Expanded(
                                            child: SizedBox(
                                              height: 32.h,
                                              child: ReusableButton(
                                                text: "Accept",
                                                onPressed: () {
                                                  Navigator.pushNamed(
                                        context,
                                        RoutesName.bakeryMapScreen,
                                        arguments: order, // 
                                      );
                                                },
                                                backgroundColor: greenColor,
                                                textColor: whiteColor,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 16.w),
                                          Expanded(
                                            child: SizedBox(
                                              height: 32.h,
                                              child: ReusableButton(
                                                text: "Reject",
                                                onPressed: () {},
                                                backgroundColor: redColor,
                                                textColor: whiteColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
}