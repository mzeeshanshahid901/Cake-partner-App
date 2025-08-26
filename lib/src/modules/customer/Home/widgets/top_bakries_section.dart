import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routes/routes_name.dart';

class TopBakeriesSection extends StatelessWidget {
  final String title;
  const TopBakeriesSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final bakeries = [
      {"name": "Amal", "image": "assets/images/Amal.png"},
      {"name": "Tehzeeb", "image": "assets/images/tehzeeb.png"},
      {"name": "Layers", "image": "assets/images/layers.png"},
      {"name": "Delice", "image": "assets/images/delice.png"},
      {"name": "De Patis Club", "image": "assets/images/depatis.png"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Montserrat",
                    color: blackColor,
                  )
              ),
              const Text("See all",
                  style: TextStyle(
                    fontSize: 12,
                    color: blackColor,
                    fontFamily: "Montserrat",
                  )),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 100.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 25.w),
            itemBuilder: (context, index) => GestureDetector(
              onTap: (){
                Navigator.pushNamed(
                  context,
                  RoutesName.customerBakeryDetails,
                  arguments: {
                    'title': 'assets/images/bakery.png',
                    'image': 'Sweet Delight Bakery',
                  },
                );

              },
              child: Column(
                children: [
                  Container(
                    height: 48.h,
                    width: 48.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(bakeries[index]["image"]!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    bakeries[index]["name"]!,
                    style: TextStyle(fontSize: 12.sp, fontFamily: "Nexa"),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            separatorBuilder: (_, __) => SizedBox(width: 25.w),
            itemCount: bakeries.length,
          ),
        ),
      ],
    );
  }
}
