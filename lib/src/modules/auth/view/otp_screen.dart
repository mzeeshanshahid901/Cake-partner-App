import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/usertype_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  final TextEditingController _pinController = TextEditingController();
  String _otpCode = "";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward();

    _pinController.addListener(() {
      setState(() {
        _otpCode = _pinController.text;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
       final userTypeProvider = Provider.of<UsertypeViewModel>(context, listen: false);
    return Scaffold(
      body: BackgroundWithBottomContainer(
        bottomChild: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.h),
            Text(
              "OTP",
              style: TextStyle(
                fontFamily: 'Nexa',
                fontWeight: FontWeight.w800,
                fontSize: 24.sp,
                color: blackColor,
              ),
            ),
            Text(
              "Enter the 6-digit code sent to your phone to verify your number.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nexa',
                fontWeight: FontWeight.w500,
                fontSize: 18.sp,
                color: blackColor,
              ),
            ),
            SizedBox(height: 25.h),
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Pinput(
                  controller: _pinController,
                  length: 6,
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Enter 6 digits';
                    }
                    return null;
                  },
                  defaultPinTheme: PinTheme(
                    width: 48.w,
                    height: 48.w,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: blackColor,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nexa',
                    ),
                    decoration: BoxDecoration(
                      color: greyColor,
                      borderRadius: BorderRadius.circular(7.r),
                    ),
                  ),
                  onCompleted: (pin) => print(pin),
                ),
              ),
            ),
            SizedBox(height: 25.h),
            ReusableButton(
              text: "Verify",
              onPressed: _otpCode.length == 6
                  ? () {
                    if(userTypeProvider.selectedUserType=="Bakery"){
Navigator.pushReplacementNamed(context, RoutesName.bottomNavigationBar);
                    }
                    else if(userTypeProvider.selectedUserType=="Rider"){
     Navigator.pushReplacementNamed(context, RoutesName.roiderBottomNavBarScreen);
                    }
                    else if(userTypeProvider.selectedUserType=="Customer"){
                      Navigator.pushReplacementNamed(context, RoutesName.bottomNavigationBarCustomer);
                    }
                    else{

                    }
                    }
                  : null, // disabled if not 6 digits
              backgroundColor: _otpCode.length == 6 ? yellowColor : greyColor,
              textColor:_otpCode.length==6? whiteColor:greyColor6
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
