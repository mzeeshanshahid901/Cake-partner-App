import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_dropdown.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/signup_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class EditBakeryProfileScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  EditBakeryProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BakerySignUpProvider>(context);

    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 60.h, bottom: 30.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset(
                          "assets/icons/back.svg",
                          height: 32.h,
                          width: 32.w,
                          colorFilter: ColorFilter.mode(
                            blackColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),


                      Stack(
  clipBehavior: Clip.none,
  children: [
    Consumer<BakerySignUpProvider>(
      builder: (context, provider, child) {
        return 
        SizedBox(
         height: 96.h,
         width: 96.w,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: provider.selectedImage != null
              ? Image.file(provider.selectedImage!,fit: BoxFit.cover,)
              : Image.asset("assets/images/logo2.png"),
          )
        );
      },
    ),
    Positioned(
     right: 5.w,
                            bottom: 8.h,
      child: GestureDetector(
        onTap: () => provider.pickImageFromGallery(),
        child:  SizedBox(
                             
                            child: SvgPicture.asset("assets/icons/camera.svg"),
                          ),
      ),
    ),
  ],
),

                  SizedBox(width: 32.w),
                    ],
                  ),
                ),
                CustomTextField(
                  label: "Bakery Name",
                  hintText: "Enter Bakery Name",
                  controller: provider.bakeryNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) =>
                      value!.isEmpty ? "Please enter bakery name" : null,
                ),
                CustomTextField(
                  label: "Owner Name",
                  hintText: "Enter Owner Name",
                  controller: provider.ownerNameController,
                  keyboardType: TextInputType.name,
                  validator: (value) =>
                      value!.isEmpty ? "Please enter owner name" : null,
                ),
                CustomTextField(
                  label: "Email Address",
                  hintText: "abcbakeshop@gmail.com",
                  controller: provider.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                      !value!.contains('@') ? "Enter valid email" : null,
                ),
                CustomTextField(
                  label: "Phone No",
                  hintText: "+92 312 456 7890",
                  controller: provider.phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) =>
                      value!.length < 10 ? "Enter valid phone" : null,
                ),
                CustomDropdownField(
                  initialValue: provider.selectedCity,
                  items: provider.cityList,
                  label: "City",
                  hint: "Select City",
                  onChanged: (value) => provider.setSelectedCity(value!),
                  validator: (value) =>
                      value == null ? "Please select a city" : null,
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  label: "Bakery Address*",
                  hintText: "Enter Bakery Address",
                  controller: provider.addressController,
                  keyboardType: TextInputType.streetAddress,
                  validator: (value) => value!.isEmpty ? "Enter address" : null,
                ),
                CustomTextField(
                  label: "Business Registration No",
                  hintText: "123456789",
                  controller: provider.businessNoController,
                  keyboardType: TextInputType.number,
                  validator: (value) => null,
                ),
                CustomTextField(
                  label: "Description",
                  hintText: "details about bakery is here...",
                  controller: provider.descriptionController,
                  keyboardType: TextInputType.multiline,
                  validator: (value) => null,
                ),
              //  SizedBox(height: 10.h),
                CustomDropdownField(
                  initialValue: provider.selectedTime,
                  items: provider.timeList,
                  label: "Opening & Closing Times",
                  hint: "Select Time",
                  onChanged: (value) => provider.setSelectedTime(value!),
                  validator: (value) => null,
                ),

                SizedBox(height: 10.h),
                CustomDropdownField(
                  initialValue: provider.selectedRadius,
                  items: provider.radiusList,
                  label: "Delivery Radius",
                  hint: "Select radius",
                  onChanged: (value) => provider.setSelectedRadius(value!),
                  validator: (value) => null,
                ),

                SizedBox(height: 20.h),
                ReusableButton(
                  text: "Save",
                  onPressed: () {
                    // if (_formKey.currentState!.validate()) {
                    // Proceed to the next step or save data
                    Navigator.pop(context); // Update with your route
                    //   }
                  },
                  backgroundColor: yellowColor,
                  textColor: whiteColor,
                ),

                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
