import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';

class BackgroundWithBottomContainer extends StatelessWidget {
  final Widget bottomChild;
  final VoidCallback? onBack;

  const BackgroundWithBottomContainer({
    Key? key,
    required this.bottomChild,
    this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        height: ScreenUtil().screenHeight,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 80.h,
                left: 28.w,
                right: 28.w,
                bottom: 20.h,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: onBack ?? (){
if(Navigator.canPop(context)) {
  Navigator.pop(context);
} else {
  SystemNavigator.pop(); // For Android — closes the app/ or home screen
}
                    },  
                    child: SvgPicture.asset(
                      "assets/icons/back.svg",
                      height: 32.h,
                      width: 32.w,
                      colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 10.h, left: 10.w),
                    child: Image.asset(
                      "assets/images/logo.png",
                      height: 134.h,
                      width: 259.w,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                  topRight: Radius.circular(40.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(30.h),
                child: bottomChild,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
