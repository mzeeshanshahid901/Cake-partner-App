import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/common/widgets/custome_small_button.dart';

class ProductDetailsTab extends StatefulWidget {
  const ProductDetailsTab({Key? key}) : super(key: key);

  @override
  State<ProductDetailsTab> createState() => _ProductDetailsTabState();
}

class _ProductDetailsTabState extends State<ProductDetailsTab> {
  int quantity = 1;
  int selectedFlavor = 0;
  int selectedSize = 0;
  int selectedCustomization = 0;

  final List<String> flavors = ["Vanilla", "Pineapple", "Strawberry", "Caramel"];
  final List<String> sizes = ["01", "02", "03", "04"];
  final List<String> customizations = ["Custom Name", "Custom Photo", "Custom Message"];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Scrollable main content
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h), // ✅ padding only here
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title + Quantity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Vanilla Cake",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (quantity > 1) quantity--;
                            });
                          },
                          child: Container(
                            width: 32.w,
                            height: 32.h,
                            decoration: BoxDecoration(
                              color: yellowColor,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: const Icon(Icons.remove, color: whiteColor, size: 15),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "$quantity",
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 10.w),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          child: Container(
                            width: 32.w,
                            height: 32.h,
                            decoration: BoxDecoration(
                              color: yellowColor,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: const Icon(Icons.add, color: whiteColor, size: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 15.h),

                /// Description
                Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry...",
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: greyColor5,
                      fontFamily: "Montserrat"),
                ),
                SizedBox(height: 20.h),

                /// Flavors
                Text("Flavors",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Montserrat",
                    )),
                SizedBox(height: 8.h),
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(flavors.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedFlavor = index);
                      },
                      child: Container(
                        height: 22.h,
                        width: 62.w,
                        decoration: BoxDecoration(
                          color: selectedFlavor == index ? yellowColor : greyColor3,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          flavors[index],
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: selectedFlavor == index ? whiteColor : blackColor,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20.h),

                /// Size
                Text("Size (in Pound)",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Montserrat",
                    )),
                SizedBox(height: 8.h),
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(sizes.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedSize = index);
                      },
                      child: Container(
                        height: 22.h,
                        width: 29.w,
                        decoration: BoxDecoration(
                          color: selectedSize == index ? Colors.orange : greyColor3,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          sizes[index],
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: selectedSize == index ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20.h),

                /// Customization Section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: yellowColor, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Customization",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Montserrat",
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Column(
                        children: List.generate(customizations.length, (index) {
                          final bool isSelected = selectedCustomization == index;
                          return Container(
                            height: 36.h,
                            margin: EdgeInsets.only(
                              bottom: index == customizations.length - 1 ? 0 : 8.h,
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            decoration: BoxDecoration(
                              color: lightpinkColor4,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              children: [
                                Radio<int>(
                                  value: index,
                                  groupValue: selectedCustomization,
                                  activeColor: yellowColor,
                                  onChanged: (val) {
                                    setState(() => selectedCustomization = val!);
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    customizations[index],
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Montserrat",
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),
              ],
            ),
          ),
        ),

        /// Fixed Bottom Section
        Container(
          height: 110.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, -2),
              )
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "PKR 2500",
                  style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                ),
                CustomeSmallButton(
                  width: 162.w,
                  height: 44.h,
                  text: 'Add to Cart',
                  textColor: whiteColor,
                  backgroundColor: yellowColor,
                  onPressed: () {},
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
