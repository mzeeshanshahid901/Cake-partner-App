import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/welcome_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WelcomeViewModel>(context, listen: false);
    return Scaffold(
      body: BackgroundWithBottomContainer(bottomChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        "WELCOME",
                        style: TextStyle(
                          fontFamily: 'Nexa',
                          fontWeight: FontWeight.w800,
                          fontSize: 24.sp,
                          color: blackColor,
                          // other style properties...
                        ),
                      ),
                      Text(
                        "Please login or sign up to continue using our app",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Nexa',
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                          color: blackColor,
                          // other style properties...
                        ),
                      ),
                        SizedBox(height: 40.h,),
                      ReusableButton(
                        text: "Login",
                        onPressed: () {
                          provider.setLoginStatus(true);
                          Navigator.pushNamed(context, RoutesName.userType);

                        },
                        backgroundColor: yellowColor,
                        textColor: whiteColor,
                      ),
                      SizedBox(height: 20.h,),
                       ReusableButton(
                        text: "Sign Up",
                        onPressed: () {
                          provider.setLoginStatus(false);
                          Navigator.pushNamed(context, RoutesName.userType);
                          //  Navigator.pushNamed(context, RoutesName.signUpScreenBakery);
                        },
                        backgroundColor: lightPinkColor,
                        textColor: blackColor,
                      ),
                        SizedBox(height: 40.h,),
                    ],
                  ),

          )  );
  }
}
