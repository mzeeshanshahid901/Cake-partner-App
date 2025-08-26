import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/phone_feild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundWithBottomContainer(
        bottomChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        "LOGIN NOW",
                        style: TextStyle(
                          fontFamily: 'Nexa',
                          fontWeight: FontWeight.w800,
                          fontSize: 24.sp,
                          color: blackColor,
                          // other style properties...
                        ),
                      ),
                      Text(
                        "Please login to continue using our app",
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
                        Container(
                          height: 88.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7.r),
                            color: greyColor
                          ),
                          child: Center(
                            child: CustomPhoneField(
                  labelText: 'Phone Number',
                  initialCountryCode: 'PK',
                  onChanged: (value) {
                    context.read<LoginViewModel>().updatePhoneNumber(value);
                  },
                ),
                          ),
                        )
,SizedBox(height: 30.h,),
                      Consumer<LoginViewModel>(
              builder: (context, loginVM, child) {
                return ReusableButton(
                  text: "Get OTP",
                  onPressed: loginVM.isPhoneValid
                      ? () {
                          Navigator.pushNamed(context, RoutesName.otpScreen);
                        }
                      : null,
                  backgroundColor:
                      loginVM.isPhoneValid ? yellowColor : greyColor4,
                  textColor:
                loginVM.  isPhoneValid
                      ? whiteColor
                      : greyColor6
                   
                );
              },
            ),
                      SizedBox(height: 25.h,),
                      Row(
                        children: [
                         Flexible(
                           child: Container(
                            height: 2.h,
                                                   color: greyColor,
                                                 
                           ),
                         ),
                         SizedBox(width: 20.w,),
                         Text("OR",style: TextStyle(
                          fontFamily: 'Nexa',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: darkGreyColor
                         ),),
                          SizedBox(width: 20.w,),
                         Flexible(
                           child: Container(
                            height: 2.h,
                                                   color: greyColor,
                                                 
                           ),
                         ),
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Container(height:  42.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: greyColor  ,
                        borderRadius: BorderRadius.circular(7.r)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/icons/google.svg",height: 21.h,width: 21.w,),
                           SizedBox(width: 20.w,),
                           Text("Connect with Google",style: TextStyle(
                          fontFamily: 'Nexa',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: blueColor
                         ),),
                        ],
                      ),
                      ),
                      
                        SizedBox(height: 40.h,), 
                    ],
                  ),),
    );
  }
}