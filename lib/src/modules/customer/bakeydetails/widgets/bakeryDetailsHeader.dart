import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/contsants/colors.dart';

class Bakerydetailsheader extends StatelessWidget {
  final String image;
  final String title;
  final int selectedIndex; // comes from parent
  final ValueChanged<int> onTabSelected; // callback to parent

  const Bakerydetailsheader({
    super.key,
    required this.image,
    required this.title,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 204.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: lightPinkColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 25.w, right: 25.w, top: 40.h),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ---------- Top Row ----------
                Row(
                  children: [
                    Container(
                      height: 70.h,
                      width: 74.w,
                      child: Image.asset('assets/images/layers.png', fit: BoxFit.fill),
                    ),
                    SizedBox(width: 20.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Layer\'s Bakeshop',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Montserrat",
                            color: blackColor,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, size: 9.sp),
                            SizedBox(width: 2.w),
                            Text(
                              "Rawalpindi",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: blackColor,
                                fontFamily: "Nexa",
                              ),
                            ),
                          ],
                        ),
                        Container(
                          height: 20.h,
                          width: 51.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.star,
                                  size: 16.sp, color: Colors.yellow),
                              SizedBox(width: 2.w),
                              Text(
                                "4.7",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: blackColor,
                                  fontFamily: "Monsterrat",
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),

            /// ---------- Tabs ----------
            Positioned(
              bottom: 0,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => onTabSelected(0),
                    child: Container(
                      height: 38.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        color: selectedIndex == 0
                            ? whiteColor.withOpacity(0.8)
                            : Colors.transparent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.r),
                          topRight: Radius.circular(8.r),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Details',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: "Montserrat",
                            color: selectedIndex == 0
                                ? blackColor
                                : Colors.grey, // active/inactive color
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 13.w),
                  GestureDetector(
                    onTap: () => onTabSelected(1),
                    child: Container(
                      height: 38.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        color: selectedIndex == 1
                            ? whiteColor.withOpacity(0.8)
                            : Colors.transparent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.r),
                          topRight: Radius.circular(8.r),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Reviews',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: "Montserrat",
                            color: selectedIndex == 1
                                ? blackColor
                                : Colors.grey, // active/inactive color
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}













// import 'package:cake_partner_app/src/core/common/widgets/custom_searchfield.dart';









// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/contsants/colors.dart';
//
// class Bakerydetailsheader extends StatefulWidget {
//    final String image;
//    final String title;
//    Bakerydetailsheader({super.key, required this.image, required this.title});
//
//   @override
//   State<Bakerydetailsheader> createState() => _BakerydetailsheaderState();
// }
//
// class _BakerydetailsheaderState extends State<Bakerydetailsheader> {
//   int selectedIndex = 0; // 0 = Details, 1 = Reviews
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 204.h,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: lightPinkColor,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(20.r),
//           bottomRight: Radius.circular(20.r),
//         ),
//       ),
//       child: Padding(
//         padding: EdgeInsets.only(left: 25.w,right:25.w ,top: 40.h),
//         child: Stack(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// ---------- Top Row ----------
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           height: 70.h,
//                           width:74.w,
//                           child: Image.asset('assets/images/layers.png',fit: BoxFit.fill,),
//                         ),
//                         SizedBox(width: 20.w),
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Layers BakeShop',
//                               style: TextStyle(
//                                   fontSize: 20.sp,
//                                   fontWeight: FontWeight.w700,
//                                   fontFamily: "Montserrat",
//                                   color: blackColor
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.location_on_outlined, size: 9.sp,),
//                                 SizedBox(width: 2.w,),
//                                 Text(
//                                   "Rawalpindi",
//                                   style: TextStyle(
//                                     fontSize: 14.sp,
//                                     fontWeight: FontWeight.w500,
//                                     color: blackColor,
//                                     fontFamily: "Nexa",
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             Container(
//                               height: 20.h,
//                               width: 51.w,
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(4.r),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(Icons.star, size: 16.sp,color: Colors.yellow,),
//                                   SizedBox(width: 2.w,),
//                                   Text(
//                                     "4.7",
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       color: blackColor,
//                                       fontFamily: "Monsterrat",
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//
//                           ],
//                         )
//                       ],
//                     ),
//
//                   ],
//                 ),
//
//                 SizedBox(height: 20.h),
//
//                 /// ---------- Search Field Row ----------
//
//               ],
//             ),
//
//             Positioned(
//               bottom: 0,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//
//                   GestureDetector(
//                     onTap:(){
//                       setState(() => selectedIndex = 0);
//                     },
//                     child: Container(
//                       height: 38.h,
//                       width: 162.w,
//                       decoration: BoxDecoration(
//                         color: selectedIndex== 0 ? whiteColor : Colors.transparent,
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(8.r),
//                           topRight: Radius.circular(8.r),
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           'Details',
//                           style: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               fontFamily: "Montserrat",
//                               color: blackColor
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(width: 13.h,),
//
//                   GestureDetector(
//                     onTap:(){
//                       setState(() => selectedIndex = 1);
//                     },
//                     child: Container(
//                       height: 38.h,
//                       width: 162.w,
//                       decoration: BoxDecoration(
//                         color: selectedIndex== 1 ? whiteColor : Colors.transparent,
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(8.r),
//                           topRight: Radius.circular(8.r),
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           'Reviews',
//                           style: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               fontFamily: "Montserrat",
//                               color: blackColor
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//
//           ],
//         )
//       ),
//     );
//   }
// }
//
// // Dummy Screens
// class DetailsScreen extends StatelessWidget {
//   const DetailsScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text("Details Content"));
//   }
// }
//
// class ReviewsScreen extends StatelessWidget {
//   const ReviewsScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text("Reviews Content"));
//   }
// }