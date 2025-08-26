import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_dropdown.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/addProduct/view_model/product_provider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {  
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: lightPinkColor2,
      appBar: CustomAppBar(
        title: "Add Product Details",
        backgroundColor: lightPinkColor2,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 16.h),
        child: Form(
          key: provider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DottedBorder(
                borderType: BorderType.RRect,
                radius: Radius.circular(8.r),
                dashPattern: [8, 6],
                strokeWidth: 1,
                color: blackColor,
                padding: EdgeInsets.symmetric(vertical: 30.h),
                child: Center(
                  child: GestureDetector(
                    onTap: () => provider.pickImages(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/upload.svg",
                          height: 32.h,
                          width: 32.w,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          "Upload Product Images",
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          "PNG, JPG (max 390 x 390)",
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              // 🌀 Animated image list
              Consumer<ProductProvider>(
                builder: (context, provider, child) {
                  return Visibility(
                    visible: provider.productImages.isNotEmpty,
                    child: SizedBox(
                      height: 60.h,
                      child: AnimationLimiter(
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.productImages.length,
                          separatorBuilder: (_, __) => SizedBox(width: 10.w),
                          itemBuilder: (context, index) {
                            final imageFile = provider.productImages[index];
                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 600),
                              child: SlideAnimation(
                                horizontalOffset: 50.0,
                                curve: Curves.easeInOut,
                                child: FadeInAnimation(
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(right: 10.w),
                                        child: Container(
                                          height: 78.h,
                                          width: 56.w,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8.r),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(4.r),
                                            child: Image.file(
                                              imageFile,
                                              height: 48.h,
                                              width: 48.w,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: -1.h,
                                        right: 1.w,
                                        child: GestureDetector(
                                          onTap: () => provider.removeImage(index),
                                          child: Container(
                                            padding: EdgeInsets.all(2.h),
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                              border: Border.all(color: Colors.white, width: 1),
                                            ),
                                            child: Icon(Icons.remove, size: 10.sp, color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
  SizedBox(height: 10.h,),
              // Product Name
              CustomTextField(
                label: "Product Name",
                hintText: "Enter product name",
                controller: provider.nameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return "Please enter product name";
                  return null;
                },
                keyboardType: TextInputType.text,
              ),

              // Product Category Row
              Row(
                children: [
                  Text(
                    "Product Category",
                    style: TextStyle(
    fontFamily: 'Montserrat',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: blackColor,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Add Category",
                    style: TextStyle(
    fontFamily: 'Montserrat',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: yellowColor,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    "+",
                    style: TextStyle(
    fontFamily: 'Montserrat',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w500,
                      color: yellowColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),

              // Product Category Field
              CustomTextField(
                label: "",
                hintText: "Enter product category",
                controller: provider.categoryController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return "Please enter product category";
                  return null;
                },
                keyboardType: TextInputType.text,
              ),
SizedBox(height: 12.h,),
              // Description
              CustomTextField(
                label: "Product Description",
                hintText: "Write about the product here...",
                controller: provider.descriptionController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return "Please enter product description";
                  return null;
                },
                keyboardType: TextInputType.text,
              ),

              Text(
                "Product Variance",
                style: TextStyle(
    fontFamily: 'Montserrat',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: blackColor,
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      initialValue: provider.selectedSize,
                      isIconRequired: false,
                      items: provider.sizeList,
                      label: "",
                      hint: "Select Size",
                      onChanged: (value) => provider.setSelectedSize(value!),
                      validator: (value) =>
                          value == null ? "Please select a size" : null,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomDropdownField(
                      initialValue: provider.selectedFalvour,
                      isIconRequired: false,
                      items: provider.flavourList,
                      label: "",
                      hint: "Select Flavors",
                      onChanged: (value) => provider.setSelectedFlavour(value!),
                      validator: (value) =>
                          value == null ? "Please select a flavour" : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25.h),
          Consumer<ProductProvider>(
  builder: (context, provider, child) {
    final isFormComplete = provider.productImages.isNotEmpty &&
        provider.nameController.text.isNotEmpty &&
        provider.categoryController.text.isNotEmpty &&
        provider.descriptionController.text.isNotEmpty &&
        provider.selectedFalvour != null &&
        provider.selectedSize != null;

    return ReusableButton(
      text: "Save Product",
      onPressed: isFormComplete
          ? () {
              if (provider.formKey.currentState!.validate()) {
                // Your save logic here
              }
            }
          : null, // Disabled when form is incomplete
      backgroundColor: isFormComplete ? yellowColor : greyColor,
      textColor: isFormComplete
          ? whiteColor
          : greyColor6
    );
  },
),

               SizedBox(height: 25.h),
            ],
          ),
        ),
      ),
    );
  }
}
