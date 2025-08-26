import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class OrderItemCard extends StatelessWidget {
  final String? orderId;
  final String customerName;
  final String addressTitle;
  final String address;
  final String? price;
  final List<String> images;
  final ScrollController scrollController;
  final bool moreTapped;
  final int showMoreIndex;
  final Widget action;
  final bool? nextToLocation;
  final bool? allRadius;

  const OrderItemCard({
    super.key,
     this.orderId,
    required this.customerName,
    required this.addressTitle,
    required this.address,
    this.price,
    this.nextToLocation,
    required this.images,
    required this.scrollController,
    required this.moreTapped,
    required this.showMoreIndex,
    required this.action,
    this.allRadius
  });

  @override
  Widget build(BuildContext context) {
    final remaining = images.length - 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: allRadius==null?BorderRadius.only(
              topLeft: Radius.circular(32.r),
              topRight: Radius.circular(32.r)
            ):BorderRadius.circular(8.r)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             if (orderId != null) ...[
  Text(
    orderId!,
    style: TextStyle(
      fontFamily: 'Montserrat',
      color: blackColor,
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
    ),
  ),
  SizedBox(height: 8.h),
],

              Visibility(
                visible: orderId!=null,
                child: SizedBox(height: 8.h)),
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
                    customerName,
                    style: TextStyle(
    fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                      color: blackColor3,
                    ),
                  ),
                  const Spacer(),

                  if(nextToLocation!=null)...[  _iconCircle("assets/icons/msg.svg"),
                  SizedBox(width: 10.w),
                  _iconCircle("assets/icons/call.svg"),],
                
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset("assets/icons/location.svg"),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          addressTitle,
                          style: TextStyle(
    fontFamily: 'Montserrat',
                            color: blackColor3,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      SizedBox(
                        width:nextToLocation==null?200.w: double.infinity,
                          child: Text(
                            address,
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
                  if(nextToLocation==null)...[  _iconCircle("assets/icons/msg.svg"),
                  SizedBox(width: 10.w),
                  _iconCircle("assets/icons/call.svg"),],
                ],
              ),
              SizedBox(height: 12.h),
             
             if(price!=null)...[
               Container(
                decoration: BoxDecoration(
                  color: yellowColor.withOpacity(0.2),
                ),
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 8.w),
                child: Text(
                  'PKR $price',
                  style: TextStyle(
    fontFamily: 'Montserrat',
                    color: yellowColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
                SizedBox(height: 20.h),
             ],
             
              
              SizedBox(
                height: 68.h,
                child: ListView.builder(
                  controller: scrollController,
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    bool showMoreStack = false;

                    if (!moreTapped && index == showMoreIndex && images.length > 4) {
                      showMoreStack = true;
                    }

                    if (moreTapped && index == showMoreIndex + 4 && images.length > index + 5) {
                      showMoreStack = true;
                    }

                    if (showMoreStack) {
                      return GestureDetector(
                        onTap: () {
                          scrollController.animateTo(
                            scrollController.position.maxScrollExtent,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeOut,
                          );
                        },
                        child: Stack(
                          children: [
                            _imageBox(images[index]),
                            _overlayBox('+$remaining more'),
                          ],
                        ),
                      );
                    }

                    return _imageBox(images[index]);
                  },
                ),
              ),
           if(action==SizedBox(height: 1,))...[
               SizedBox(height: 30.h),
              action,
           ]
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

  Widget _imageBox(String image) => Container(
        margin: EdgeInsets.only(right: 8.w),
        width: 68.w,
        height: 68.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.71.r),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
      );

  Widget _overlayBox(String text) => Container(
        width: 68.w,
        height: 68.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: blackColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(3.71.r),
        ),
        child: Text(
          text,
          style: TextStyle(
    fontFamily: 'Montserrat',
            color: whiteColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
}
