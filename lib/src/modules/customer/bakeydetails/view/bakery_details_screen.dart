  import 'package:cake_partner_app/src/core/contsants/colors.dart';
  import 'package:cake_partner_app/src/modules/bakery/home/widgets/home_header.dart';
  import 'package:cake_partner_app/src/modules/bakery/home/widgets/home_items.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:flutter_svg/flutter_svg.dart';

  import '../widgets/bakeryDetails.dart';
  import '../widgets/bakeryDetailsHeader.dart';
  import '../widgets/bakey_reviews.dart';
  class BakeryDetailsScreen extends StatefulWidget {
    final String title;
    final String image;
     BakeryDetailsScreen({super.key, required this.title, required this.image});

    @override
    State<BakeryDetailsScreen> createState() => _BakeryDetailsScreenState();
  }

  class _BakeryDetailsScreenState extends State<BakeryDetailsScreen> {
    int selectedIndex = 0; // 0 = Details, 1 = Reviews
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: whiteColor,
        body: Column(
          children: [
            Bakerydetailsheader(
              image: widget.image,
              title: widget.title,
              selectedIndex: selectedIndex,
              onTabSelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
            Expanded(
              child: IndexedStack(
                index: selectedIndex,
                children: [
                  const Bakerydetails(),
                  BakeryReviewsScreen()
                ],
              ),
            )

            //BakeryHomeItems(),
          ],
        ),
      );
    }
  }

