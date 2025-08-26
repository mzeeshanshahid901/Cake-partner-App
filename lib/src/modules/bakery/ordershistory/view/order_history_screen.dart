import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/completed_order_history.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/pending_orders.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/rejected_order_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
      backgroundColor: lightPinkColor2,
        appBar: AppBar(
          centerTitle: true,
              backgroundColor: lightPinkColor2,
          title: const Text('Order History'),
          leading: GestureDetector(
            onTap: (){
            SystemNavigator.pop();
            },
            child: SizedBox(
                  height: 32.h,
              width: 32.w,
              child: Center(
                child: SvgPicture.asset("assets/icons/back.svg",
                
                           // hei
                colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          bottom: TabBar(
            indicatorPadding: EdgeInsets.zero,
            labelPadding: EdgeInsets.zero,
            padding: EdgeInsets.zero,

            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: 2.5.w, color: yellowColor),
              insets: EdgeInsets.symmetric(
                horizontal:
                    (screenWidth / 3) / 2.3, // 40 is approx tab text width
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
            tabs: [
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
              Tab(text: 'Rejected'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PendingOrderHistoryContent(),
            CompletedOrderHistoryContent(),
            RejectedOrderHistoryContent(),
          ],
        ),
      ),
    );
  }
}


