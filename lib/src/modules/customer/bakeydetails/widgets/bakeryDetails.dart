import 'dart:ffi';

import 'package:cake_partner_app/src/modules/customer/BakeyDetails/widgets/category_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/common/widgets/custom_searchfield.dart';
import '../../../../core/contsants/colors.dart';
import 'cake_section_bakery.dart';

class Bakerydetails extends StatefulWidget {
  const Bakerydetails({super.key});

  @override
  State<Bakerydetails> createState() => _BakerydetailsState();
}

class _BakerydetailsState extends State<Bakerydetails> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 32.h,),
            CategorySection(),
        
            SizedBox(height: 32.h,),
        
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 26.w),
              child: Row(
                children: [
                  Expanded(
                    child: SearchField(),
                  ),
                  SizedBox(width: 25.w,),
                  Container(
                    height: 45.h,
                    width: 45.w,
                    decoration: BoxDecoration(
                      color: yellowColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.r),
                        topRight: Radius.circular(8.r),
                        bottomRight: Radius.circular(8.r),
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/icons/search.svg",
                        width: 18.w, // smaller size
                        height: 18.h,
                        color: whiteColor,// smaller size
                      ),
                    ),
                  ),
                ],
              ),
            ),
        
            SizedBox(height: 32.h,),
        
            CakeSectionBakery(title: 'Wedding Cakes',),
        
            SizedBox(height: 32.h,),
        
            CakeSectionBakery(title: 'Chocolate Cakes',),
        
            SizedBox(height: 32.h,),
        
            CakeSectionBakery(title: 'Anniversary Cakes',),
        
            SizedBox(height: 32.h,),
        
            CakeSectionBakery(title: 'Birthday Cakes',),

            SizedBox(height: 32.h,),
        
        
        
        
          ],
        ),
      ),
    );
  }
}
