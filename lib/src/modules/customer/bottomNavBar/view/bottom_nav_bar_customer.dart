
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/addProduct/view/add_product.dart';
import 'package:cake_partner_app/src/modules/bakery/bakeyProfile/view/bakery_profie.dart';
import 'package:cake_partner_app/src/modules/bakery/bottomNavBar/viewmodel/bakery_bottom_nav_bar_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/home/view/bakery_home_screen.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/view/order_history_screen.dart';
import 'package:cake_partner_app/src/modules/customer/Home/view/customer_home.dart';
import 'package:cake_partner_app/src/modules/rider/bottomNavBar/viewmodel/bakery_bottom_nav_bar_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/orderhistory/view/rider_order_history.dart';
import 'package:cake_partner_app/src/modules/rider/riderhome/view/rider_home.dart';
import 'package:cake_partner_app/src/modules/rider/riderprofile/view/rider_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../addtocart/customer Cart/view/customer_cart.dart';
import '../../customerprofile/view/customer_profile.dart';



class CustomerBottomNavBarScreen extends StatelessWidget {
  CustomerBottomNavBarScreen({super.key});

  final List<Widget> _screens = [
    HomeScreen(),
    CartScreen(),
    CustomerProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RiderBottomNavBarProvider>(context);

    return Scaffold(
      body: _screens[provider.currentIndex],
      bottomNavigationBar: Container(
        width: double.infinity,
        // height: 75.h,
        padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 8.h),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius:  BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
          boxShadow: [
            BoxShadow(
              color: blackColor.withValues(alpha:0.16),
              offset: const Offset(0, -2),
              blurRadius: 8,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: provider.currentIndex,
          onTap: provider.changeIndex,
          selectedItemColor: lightPinkColor,
          unselectedItemColor: blackColor.withValues(alpha: 0.8),
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedLabelStyle:  TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: lightPinkColor
          ),
          unselectedLabelStyle: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: blackColor.withValues(alpha: 0.8)
          ),
          items: [
            _buildBottomNavigationBarItem(
              iconPath: provider.currentIndex==0?"assets/icons/homeS.svg":"assets/icons/home.svg",
              label: "Home",
              isSelected: provider.currentIndex == 0,
            ),
            _buildBottomNavigationBarItem(
              iconPath: provider.currentIndex==1?"assets/icons/cartP.svg":"assets/icons/cart.svg",
              label: "Cart",
              isSelected: provider.currentIndex == 1,
            ),
            _buildBottomNavigationBarItem(
              iconPath: provider.currentIndex==2?"assets/icons/profileS.svg":"assets/icons/profile.svg",
              label: 'Profile',
              isSelected: provider.currentIndex == 2,
            ),
          ],
        ),

      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String iconPath,
    required String label,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.only(bottom: 8.h,),
        child:
        iconPath!="assets/icons/homeS.svg"?
        SvgPicture.asset(iconPath, height: 21.h,width: 21.w,
          colorFilter: ColorFilter.mode(
              isSelected?lightPinkColor:blackColor.withValues(alpha: 0.8),
              BlendMode.srcIn),
        ):SvgPicture.asset(iconPath, height: 21.h,width: 21.w,
        ),
      ),
      label: label,
    );
  }
}
