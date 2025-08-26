import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/common/widgets/upload_document_container.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/document_uploadviewmodel.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/document_uploadviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RiderSignUpdocument extends StatelessWidget {
  const RiderSignUpdocument({super.key});

  @override
  Widget build(BuildContext context) {
     final providerr = Provider.of<RiderDocumentUploadProvider>(context, listen: false);
    return Scaffold(
      body: BackgroundWithBottomContainer(bottomChild: Column(
      
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Center(
                        child: Text(
                          "UPLOAD\nDOCUMENTS",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Nexa',
                            fontWeight: FontWeight.w800,
                            fontSize: 24.sp,
                            color: blackColor,
                            // other style properties...
                          ),
                        ),
                      ),
                      SizedBox(height: 25.h,),
                       UploadDocumentContainer(label: 'Profile Photo*', hint: 'Upload Photo', type: 'photo',role: 'rider',),
                        SizedBox(height: 20.h,), 
                        UploadDocumentContainer(label: 'Driving License*', hint: 'Upload License', type: 'riderLicense',role: 'rider',),
          
                     Consumer<RiderDocumentUploadProvider>(
  builder: (context, docProvider, child) {
    return Visibility(
      visible: providerr.riderPhoto==null&&providerr.isNextClicked==true&&providerr.license==null, // show if not uploaded
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10.w),
        child: Text(
          "Please Upload CNIC",
          style: TextStyle(
            fontFamily: 'Nexa',
            fontWeight: FontWeight.w800,
            fontSize: 12.sp,
            color: redColor,
          ),
        ),
      ),
    );
  },
),
   SizedBox(height: 20.h,), 
         Consumer<RiderDocumentUploadProvider>(
  builder: (context, docProvider, child) {
    return ReusableButton(
      text: "Next",
      onPressed: docProvider.riderPhoto != null && docProvider.license != null
          ? () {
              docProvider.setNextButtonValue(true);
              Navigator.pushReplacementNamed(context, RoutesName.roiderBottomNavBarScreen);
            }
          : null,
      backgroundColor: docProvider.riderPhoto != null && docProvider.license != null
          ? yellowColor
          : greyColor,
      textColor: docProvider.riderPhoto != null && docProvider.license != null
          ? whiteColor
          : greyColor6,
    );
  },
),

                        SizedBox(height: 40.h,), 
                    ],
                  ),),
  
    );
  }
}