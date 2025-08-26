import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/contsants/image_constant.dart';
import 'package:cake_partner_app/src/modules/rider/orderhistory/widgets/completed_orders.dart';
import 'package:cake_partner_app/src/modules/rider/orderhistory/widgets/pending_orders_content.dart';
import 'package:cake_partner_app/src/modules/rider/orderhistory/widgets/rejected_orders%20copy.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RiderOrderHistoryScreen extends StatelessWidget {
  const RiderOrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: lightPinkColor2,
        appBar: AppBar(
          backgroundColor: lightPinkColor2,
          title: const Text('Order History'),
          leading: GestureDetector(
            onTap: () {
              SystemNavigator.pop();
            },
            child: SizedBox(
              height: 32.h,
              width: 32.w,
              child: Center(
                child: SvgPicture.asset(
                  ImageConstant.backIcon,
                  colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(48.h),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                /// 🔹 Full straight grey line under all tabs
                Container(
                  height: 2.h,
                  color: greyColor3,
                  width: 328.w,
                ),

                /// 🔹 TabBar with yellow indicator for selected tab
                TabBar(
                  indicatorPadding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.zero,
                  padding: EdgeInsets.zero,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(width: 2.5.w, color: yellowColor),
                    insets: EdgeInsets.symmetric(
                      horizontal: (screenWidth / 3) / 2.3,
                    ),
                  ),
                  dividerColor: Colors.transparent,
                  labelStyle: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w800,
                    fontSize: 12.sp,
                    color: blackColor,
                  ),
                  labelColor: blackColor,
                  unselectedLabelColor: blackColor,
                  tabs: const [
                    Tab(text: 'Completed'),
                    Tab(text: 'Pending'),
                    Tab(text: 'Rejected'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            RiderCompletedOrderHistoryContent(),
            RiderPendingOrderHistoryContent(),
            RiderRejectedOrderHistoryContent(),
          ],
        ),
      ),
    );
  }
}
