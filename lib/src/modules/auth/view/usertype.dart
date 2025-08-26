import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/welcome_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../view_model/usertype_view_model.dart';

class SelectUserType extends StatelessWidget {
  const SelectUserType({super.key});

  @override
  Widget build(BuildContext context) {
    final welcomeProvider = Provider.of<WelcomeViewModel>(context, listen: false);
    return ChangeNotifierProvider(
      create: (_) => UsertypeViewModel(),
      child: Scaffold(
        body: BackgroundWithBottomContainer(
          bottomChild: Consumer<UsertypeViewModel>(
            builder: (context, usertypeVM, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10.h),
                Text(
                  "PARTNER TYPE",
                  style: TextStyle(
                    fontFamily: 'Nexa',
                    fontWeight: FontWeight.w800,
                    fontSize: 24.sp,
                    color: blackColor,
                  ),
                ),
                SizedBox(height: 25.h),
        AnimationLimiter(
  child: ListView.builder(
    padding: EdgeInsets.zero,
    itemCount: usertypeVM.userTypes.length,
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(), // since it's inside column
    itemBuilder: (context, index) {
      final userType = usertypeVM.userTypes[index];
      final isSelected = usertypeVM.selectedUserType == userType;

      return AnimationConfiguration.staggeredList(
        position: index,
        delay: Duration(milliseconds: 200), // control delay between items
        child: SlideAnimation(
          verticalOffset: 50.0,
          duration: Duration(milliseconds: 500),
          child: FadeInAnimation(
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: GestureDetector(
                onTap: () {
                  usertypeVM.selectUserType(userType);
                },
                child: Container(
                  height: 44.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: greyColor,
                    borderRadius: BorderRadius.circular(7.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          userType,
                          style: TextStyle(
                            fontFamily: 'Nexa',
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            color: lightBlackColor,
                          ),
                        ),
                        isSelected
                            ? SvgPicture.asset(
                                "assets/icons/radioButton.svg",
                                height: 21.h,
                                width: 21.w,
                              )
                            : SizedBox(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  ),
),

 SizedBox(height: 25.h),
                ReusableButton(
                  text: "Next",
                  onPressed: usertypeVM.selectedUserType.isNotEmpty
                      ? () {
                         if(welcomeProvider.islogin){
                           if (usertypeVM.selectedUserType == "Bakery") {
                            Navigator.pushNamed(context, RoutesName.loginView);
                          } else if (usertypeVM.selectedUserType == "Rider") {
                            Navigator.pushNamed(context, RoutesName.signUpScreenRider);
                          } else if (usertypeVM.selectedUserType == "Customer") {
                           Navigator.pushNamed(context, RoutesName.loginView);
                          }
                         }
                         else{
                          if (usertypeVM.selectedUserType == "Bakery") {
                            Navigator.pushNamed(context, RoutesName.signUpScreenBakery);
                          } else if (usertypeVM.selectedUserType == "Rider") {
                           Navigator.pushNamed(context, RoutesName.signUpScreenRider);
                          } else if (usertypeVM.selectedUserType == "Customer") {
                           Navigator.pushNamed(context, RoutesName.customerSignup);
                          }
                         }
                    }
                      : null,
                  backgroundColor:
                  usertypeVM.selectedUserType.isNotEmpty
                      ? yellowColor
                      : greyColor,

                  textColor:
                  usertypeVM.selectedUserType.isNotEmpty?
                   whiteColor:greyColor6
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}