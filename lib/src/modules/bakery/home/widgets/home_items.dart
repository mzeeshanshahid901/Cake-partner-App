import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/home/view_model/cake_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
class BakeryHomeItems extends StatelessWidget {
  const BakeryHomeItems({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CakeProvider>(context);

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all( 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Category Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Category", style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 18.sp, fontWeight: FontWeight.w800,color: blackColor)),
                  Text("See all", style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 12.sp, color: blackColor,fontWeight: FontWeight.w500)),
                ],
              ),
              SizedBox(height: 15.h),
              SizedBox(
                height: 80.h,
                child: AnimationLimiter(
  child: ListView.separated(
    physics: const BouncingScrollPhysics(),
    scrollDirection: Axis.horizontal,
    itemCount: provider.categories.length,
    separatorBuilder: (_, __) => SizedBox(width: 10.w),
    itemBuilder: (context, index) {
      final category = provider.categories[index];
      return AnimationConfiguration.staggeredList(
        position: index,
        duration: const Duration(milliseconds: 500),
        child: SlideAnimation(
          horizontalOffset: 50.0,
          child: FadeInAnimation(
            child: GestureDetector(
              onTap: () => provider.selectCategory(index),
              child: SizedBox(
                width: 56.w,
                height: 78.h,
                child: Column(
                  children: [
                    Container(
                      height: 56.h,
                      width: 56.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: category.isSelected ? lightPinkColor : greyColor3,
                          width: 4.h,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4.r),
                        child: Image.asset(
                          category.image,
                          height: 48.h,
                          width: 48.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      category.name,
                      style: TextStyle(
                        fontFamily: 'Nexa',
                        fontWeight: FontWeight.w700,
                        color: blackColor,
                        fontSize: 10.sp,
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
   ),
              SizedBox(height: 20.h),
              // GridView inside scrollable area
              AnimationLimiter(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: provider.cakes.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.67,
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                  ),
                  itemBuilder: (context, index) {
                    final cake = provider.cakes[index];
                    return AnimationConfiguration.staggeredGrid(
                       position: index,
        columnCount: 2,
        duration: const Duration(milliseconds: 500),
                      child: SlideAnimation(
                        verticalOffset: 50.0,
                        child: FadeInAnimation(
                          child: GestureDetector(
                            onTap: (){
                              Navigator.pushNamed(context, RoutesName.productDetails);
                            },
                            child: Container(
                            padding: EdgeInsets.only(bottom: 20.h),
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.circular(12.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: blackColor.withValues(alpha:0.1),
                                      blurRadius: 4.r,
                                      offset: Offset(0, 2.h), // changes position of shadow
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    /// Cake image at the top
                                   
                              
                                    /// Yellow container at the bottom
                                    Positioned(
                                      top:50 ,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        height: 80.h,
                                        decoration: BoxDecoration(
                                          color: greyColor3,
                                          borderRadius: BorderRadius.circular(8.r),
                                        ),
                                        padding: EdgeInsets.all(8.w),
                                        ),
                                    ),
                                     Positioned(
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        height: 116.h,
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                                        ),
                                        child: Image.asset(
                                            cake.image,
                                            height: 116.h,
                                           // fit: BoxFit.cover,
                                            width: double.infinity,
                                          ),
                                      ),
                                    ),
                                 
                              Positioned(
                                bottom: 0,
                                left: 10.w,
                                right: 10.w,
                                   child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(cake.title, style: TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w800,
                                                     color: blackColor,
                                                     fontSize: 14.sp,
                                              )),
                                              SizedBox(height: 4.h),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                     children: [
                                                       Icon(Icons.star, size: 11.sp, color: Colors.orange),
                                                       SizedBox(width: 2.w),
                                                       Text("${cake.rating}", style: TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w500,
                                                     color: blackColor,
                                                     fontSize: 9.sp,
                                              )),
                                                     ],
                                              ),
                                                SizedBox(height: 4.h),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Text("Price", style: TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w800,
                                                     color: blackColor,
                                                     fontSize: 14.sp,
                                              )),
                                                       Text(cake.price.toString(), style:  TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w400,
                                                     color: blackColor,
                                                     fontSize: 10.sp,
                                              ))
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Text("Items", style: TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w800,
                                                     color: blackColor,
                                                     fontSize: 14.sp,
                                              )),
                                                       Text(cake.items.toString(), style:  TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w400,
                                                     color: blackColor,
                                                     fontSize: 10.sp,
                                              ))
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      Text("Orders", style: TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w800,
                                                     color: blackColor,
                                                     fontSize: 14.sp,
                                              )),
                                                       Text(cake.orders.toString(), style:  TextStyle(
    fontFamily: 'Montserrat',
                                                     fontWeight: FontWeight.w400,
                                                     color: blackColor,
                                                     fontSize: 10.sp,
                                              ))
                                                    ],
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
                        ),
                      ),
                    );
                   
                       },
                ),
              ),
              SizedBox(height: 20.h,)
            ],
          ),
        ),
      ),
    );
  }
}
