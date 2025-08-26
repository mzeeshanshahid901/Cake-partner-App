import 'package:cake_partner_app/src/core/common/widgets/background_with_bottom_container.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/common/widgets/upload_document_container.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/document_uploadviewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BakerySignUpdocument extends StatelessWidget {
  const BakerySignUpdocument({super.key});

  @override
  Widget build(BuildContext context) {
     final provider = Provider.of<DocumentUploadProvider>(context, listen: false);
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
                       UploadDocumentContainer(label: 'Bakery Logo', hint: 'Upload Bakery Logo', type: 'logo',role: 'bakery',),
                        SizedBox(height: 20.h,), 
                        UploadDocumentContainer(label: 'FSSAI / Food License', hint: 'Upload License', type: 'license',role: 'bakery'),
                        SizedBox(height: 20.h,), 
                        UploadDocumentContainer(label: 'Owner’s CNIC*', hint: 'Upload CNIC', type: 'cnic',role: 'bakery'),
                     Consumer<DocumentUploadProvider>(
  builder: (context, docProvider, child) {
    return Visibility(
      visible: provider.cnic==null&&provider.isNextClicked==true, // show if not uploaded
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
                      Consumer<DocumentUploadProvider>(
  builder: (context, provider, child) {
    return ReusableButton(
      text: "Next",
      onPressed: provider.cnic != null 
          ? () {
              provider.setNextButtonValue(true);
              Navigator.pushNamed(context, RoutesName.bankDetailsScreen);
            }
          : null, // Disable button when condition fails
      backgroundColor: provider.cnic != null
          ? yellowColor
          : greyColor,
      textColor: provider.cnic != null 
          ? whiteColor
          : greyColor6
    );
  },
),

                    
                        SizedBox(height: 40.h,), 
                    ],
                  ),),
  
    );
  }
}