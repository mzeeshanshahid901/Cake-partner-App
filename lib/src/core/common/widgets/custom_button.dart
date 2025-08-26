import 'package:animations/animations.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReusableButton extends StatefulWidget {
  final double? radius;
  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final String? prefixIconPth;
  final Color? borderColor;

  const ReusableButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
    this.prefixIconPth,
    this.borderColor,
    this.radius
  });

  @override
  State<ReusableButton> createState() => _ReusableButtonState();
}

class _ReusableButtonState extends State<ReusableButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200), // Increased duration
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _controller,
        child: SizedBox(
          height: 51.h,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.backgroundColor,
              
              shape: RoundedRectangleBorder(
                
                borderRadius: BorderRadius.circular(widget.radius ?? 7.r),
                side:  BorderSide(color:widget.backgroundColor==whiteColor&&widget.borderColor==null?
                
                yellowColor:
                widget.backgroundColor==whiteColor&&widget.borderColor!=null?
                widget.borderColor!:
                widget.backgroundColor, width: 1.w), // Yellow border
              ),
            ),
            onPressed: widget.onPressed,
            child: widget.prefixIconPth != null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        widget.prefixIconPth!,
                        height: 24.h,
                        width: 24.w,
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        widget.text,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: widget.textColor,
                        ),
                      ),
                    ],
                  )
                : Text(
                    widget.text,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: widget.textColor,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
