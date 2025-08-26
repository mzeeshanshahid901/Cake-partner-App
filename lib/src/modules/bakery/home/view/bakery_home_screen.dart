import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/home/widgets/home_header.dart';
import 'package:cake_partner_app/src/modules/bakery/home/widgets/home_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
class BakeryHome extends StatelessWidget {
  const BakeryHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: Column(
        children: [
   const BakeryDashboardHeader(), 
   BakeryHomeItems(),
        ],
      ),
    );
  }
}