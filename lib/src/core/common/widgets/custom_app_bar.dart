import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? leadingPath;
  final String? actionPath;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leadingPath,
    this.actionPath,
    required this.backgroundColor
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: backgroundColor,
      clipBehavior: Clip.none,
      foregroundColor: backgroundColor,
      surfaceTintColor: backgroundColor,
      backgroundColor: backgroundColor,
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      leading: leadingPath != null
          ? Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: SizedBox(
                  height: 8.h,
                  width: 8.w,
                  child: Center(
                    child: SvgPicture.asset(
                      leadingPath!,
                      colorFilter: const ColorFilter.mode(
                          Colors.black, BlendMode.srcIn),
                    ),
                  ),
                ),
              ),
            )
          : null,
      title: Text(
        title,
        style: TextStyle(
    fontFamily: 'Montserrat',
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
          color: Colors.black,
        ),
      ),
      actions: actionPath != null
          ? [
              Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: SvgPicture.asset(actionPath!),
              )
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
