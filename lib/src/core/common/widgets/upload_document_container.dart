import 'dart:io';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/document_uploadviewmodel.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/document_uploadviewmodel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../core/contsants/colors.dart'; // Update your path accordingly

class UploadDocumentContainer extends StatelessWidget {
  final String role;
  final String label;
  final String hint;
  final String type; // 'logo', 'license', 'cnic'
  const UploadDocumentContainer({super.key, required this.label, required this.hint, required this.type, required this.role});

  Future<void> pickBakeryDocument(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'png', 'jpg'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final provider = context.read<DocumentUploadProvider>();
      if (type == 'logo') {
        provider.setBakeryLogo(file);
      } else if (type == 'license') {
        provider.setLicense(file);
      } else if (type == 'cnic') {
        provider.setCnic(file);
      }
    }
  }

  Future<void> pickRiderDocument(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'png', 'jpg'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final provider = context.read<RiderDocumentUploadProvider>();
      if (type == 'photo') {
        provider.setRiderPhoto(file);
      } else if (type == 'riderLicense') {
        provider.setLicense(file);
      } 
    }
  }

  @override
  Widget build(BuildContext context) {
    final providerBakery = context.watch<DocumentUploadProvider>();
     final providerRider = context.watch<RiderDocumentUploadProvider>();
    File? selectedFile;
    if (type == 'logo') {
      selectedFile = providerBakery.bakeryLogo;
    } else if (type == 'license') {
      selectedFile = providerBakery.license;
    } else if (type == 'cnic') {
      selectedFile = providerBakery.cnic;
    }
    else if (type == 'photo') {
      selectedFile = providerRider.riderPhoto;
    }
      else if (type == 'riderLicense') {
      selectedFile = providerRider.license;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        _buildLabelWithAsterisk(context, label),
        SizedBox(height: 10.h,),
        GestureDetector(
          onTap: (){
if(role == 'bakery'){
  pickBakeryDocument(context);
}

else if(role == 'rider'){
pickRiderDocument(context);
}
          },
          child: Container(
            height: 44.h,
            width: double.infinity,
           padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              border: Border.all(color: greyColor2),
              borderRadius: BorderRadius.circular(8.r),
              color: blueGreyColor,
            ),
            child: Row(
              children: [
                SizedBox(
                  height: 18.h,
                  width: 18.w,
                  child: SvgPicture.asset(
                    'assets/icons/upload.svg',
        colorFilter: ColorFilter.mode(lightBlackColor3, BlendMode.srcIn),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: selectedFile == null
                      ? Text(
                          hint,
                          style:  TextStyle(
    fontFamily: 'Montserrat',
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: lightBlackColor2,
          ),
                        )
                      : Text(
                          selectedFile.path.split('/').last,
                          style:  TextStyle(
    fontFamily: 'Montserrat',
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: lightBlackColor2,
          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
    Widget _buildLabelWithAsterisk(BuildContext context, String label) {
    if (label.contains('*')) {
      final parts = label.split('*');
      return RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: parts[0],
              style: TextStyle(
    fontFamily: 'Montserrat',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: blackColor,
              ),
            ),
            TextSpan(
              text: '*',
              style: TextStyle(
    fontFamily: 'Montserrat',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: redColor,
              ),
            ),
            if (parts.length > 1)
              TextSpan(
                text: parts.sublist(1).join('*'),
              ),
          ],
        ),
      );
    } else {
      return Text(label);
    }
  }

}
