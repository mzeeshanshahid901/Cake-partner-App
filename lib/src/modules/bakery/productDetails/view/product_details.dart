import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/productDetails/view_model/product_details_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/productDetails/widgets/description_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductDetailsProvider>(context);
    final product = provider.product;

    return Scaffold(
      backgroundColor: lightPinkColor2,
      body: Padding(
        padding:  EdgeInsets.all(16.h),
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 10.w,vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: 35.h),
                          child: GestureDetector(
                            onTap: (){
                              Navigator.pop(context);
                            },
                            child: SizedBox(
                                            height: 36.h,
                                            width: 36.w,
                                             child: Center(
                                               child: SvgPicture.asset("assets/icons/back.svg",
                                               colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),),
                                             ),
                                           ),
                          ),
                        ),
               SizedBox(width: 20.w,),
            Flexible(
              child: Image.asset(
                    provider.product.imagePaths[provider.selectedImageIndex],
                     height: 241.h,
                  ),
            ),
               SizedBox(width: 20.w,),
               Padding(
                 padding:  EdgeInsets.symmetric(vertical: 35.h),
                 child: Container(
                  height: 36.h,
                  width: 36.w,
                  decoration: BoxDecoration(
                    color: whiteColor2,
                    borderRadius: BorderRadius.circular(5.r),
                    boxShadow:  [BoxShadow(
                      color: greyColor.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),]
                  ),
                   child: Center(
                     child: SvgPicture.asset("assets/icons/edit.svg",
                     colorFilter: ColorFilter.mode(blackColor, BlendMode.srcIn),),
                   ),
                 ),
               ),
                    ],),
             SizedBox(height: 30.h),
            
            // Image thumbnails
            SizedBox(
              height: 70.h,
              child: SizedBox(
  height: 70.h,
  child: AnimationLimiter(
    child: ListView.separated(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: provider.product.imagePaths.length,
      separatorBuilder: (_, __) => SizedBox(width: 5.w),
      itemBuilder: (context, index) {
        return AnimationConfiguration.staggeredList(
          position: index,
          duration: const Duration(milliseconds: 400),
          child: SlideAnimation(
            verticalOffset: 30.0,
            child: FadeInAnimation(
              child: GestureDetector(
                onTap: () => provider.selectImage(index),
                child: Container(
                  height: 70.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: provider.selectedImageIndex == index ? lightPinkColor : greyColor3,
                      width: 8.w,
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.asset(
                      provider.product.imagePaths[index],
                      fit: BoxFit.cover,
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
),
   ),
            
                 SizedBox(height: 20.h),
                Row(
                  children: [
                    Text(product.name, style:  TextStyle(
    fontFamily: 'Montserrat',fontSize: 20.sp, fontWeight: FontWeight.w700,
                    color: blackColor)),
                    const Spacer(),
                    Text("PKR 2500", style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 20.sp, fontWeight: FontWeight.w800,
                    color: yellowColor)),
                  ],
                ),
                 SizedBox(height: 20.h),
                 DescriptionText(text: product.description),
                 SizedBox(height: 20.h),
                Text("Flavors", style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 14.sp, fontWeight: FontWeight.w800,
                    color: blackColor)),
               Wrap(
  spacing: 8.w,
  children: AnimationConfiguration.toStaggeredList(
    duration: const Duration(milliseconds: 400),
    childAnimationBuilder: (widget) => SlideAnimation(
      horizontalOffset: 50.0,
      child: FadeInAnimation(child: widget),
    ),
    children: List.generate(product.flavors.length, (index) {
      final isSelected = provider.selectedFlavorIndex == index;
      return ChoiceChip(
        showCheckmark: false,
        label: Text(product.flavors[index],
          style: TextStyle(fontFamily: 'Montserrat', fontSize: 12.sp, fontWeight: FontWeight.w500, color: blackColor),
        ),
        side: BorderSide.none,
        selected: isSelected,
        selectedColor: yellowColor,
        backgroundColor: greyColor3,
        onSelected: (_) => provider.selectFlavor(index),
      );
    }),
  ),
),


                const SizedBox(height: 16),
                Row(
                  children: [
                    Text("Size", style:  TextStyle(
    fontFamily: 'Montserrat',fontSize: 14.sp, fontWeight: FontWeight.w800,
                    color: blackColor)),
                                        Text(" (in Pound)", style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 12.sp, fontWeight: FontWeight.w500,
                    color: blackColor)),
                  ],
                ),
               Wrap(
  spacing: 8.w,
  children: AnimationConfiguration.toStaggeredList(
    duration: const Duration(milliseconds: 400),
    childAnimationBuilder: (widget) => SlideAnimation(
      horizontalOffset: 50.0,
      child: FadeInAnimation(child: widget),
    ),
    children: List.generate(product.sizes.length, (index) {
      return ChoiceChip(
        showCheckmark: false,
        selectedColor: yellowColor,
        side: BorderSide.none,
        backgroundColor: greyColor3,
        label: Text(
          product.sizes[index],
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: blackColor,
          ),
        ),
        selected: provider.selectedSizeIndex == index,
        onSelected: (_) => provider.selectSize(index),
      );
    }),
  ),
),

                const SizedBox(height: 20),
                Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: AnimationConfiguration.toStaggeredList(
    duration: const Duration(milliseconds: 500),
    childAnimationBuilder: (widget) => SlideAnimation(
      verticalOffset: 50.0,
      child: FadeInAnimation(child: widget),
    ),
    children: const [
      InfoTile(label: "Total Items", value: "48", alignment: "start"),
      InfoTile(label: "Orders", value: "12", alignment: "center"),
      InfoTile(label: "Items Left", value: "36", alignment: "end"),
    ],
  ),
),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final String alignment;
  const InfoTile({super.key, required this.label, required this.value, required this.alignment});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment == "start" ? CrossAxisAlignment.start :alignment=="center"? CrossAxisAlignment.center:CrossAxisAlignment.end,
      children: [
          Text(label, style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 14.sp, fontWeight: FontWeight.w800,
                    color: blackColor)),
          const SizedBox(height: 4),
        Padding(
          padding:  EdgeInsets.only(left:alignment=='start'?10.w:0,right: alignment=="end"?10.w:0,bottom: 80.h),
          child: Container(
            height: 32.h,
            width: 32.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: greyColor3
            ),
            child: Center(
              child: Text(
              textAlign: TextAlign.center,
                value, style: TextStyle(
    fontFamily: 'Montserrat',fontSize: 12.sp, fontWeight: FontWeight.w500,
                    color: blackColor)),
            ))
        ),
        
      
      ],
    );
  }
  
}


