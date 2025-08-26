import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/common/widgets/custom_edit_textfield.dart';
import '../../../../core/common/widgets/custome_small_button.dart';

class CustomerReview extends StatefulWidget {
  const CustomerReview({super.key});

  @override
  State<CustomerReview> createState() => _CustomerReviewState();
}

class _CustomerReviewState extends State<CustomerReview> {
  int _rating = 0;
  final TextEditingController _reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: whiteColor,
          leading: IconButton(
            icon:  Icon(Icons.arrow_back, color: blackColor,size: 32.sp,),
            onPressed: () => Navigator.pop(context),
          ),
          centerTitle: true,
          title: Text(
            "Review",
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              fontFamily: "Montserrat",
              color: blackColor,
            ),
          ),
        ),
      ),

      /// ⭐ Body with stars + textfield
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ⭐ Star Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < _rating ? Icons.star : Icons.star_border,
                    color: CpblueColor, // your indigo color
                    size: 42.sp,
                  ),
                  onPressed: () {
                    setState(() => _rating = index + 1);
                  },
                );
              }),
            ),
            SizedBox(height: 20.h),

            /// Review TextField
            CustomEditTextField(
              label: "Write Review",
              controller: _reviewController,
              keyboardType: TextInputType.multiline,
            ),
           Spacer(),
           Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Center(
                child: CustomeSmallButton(
                  text: "Send",
                  width: 327.w,
                  height: 50.h,
                  backgroundColor: yellowColor,
                  textColor: whiteColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  onPressed: () {
                    if (_rating == 0 || _reviewController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please give rating & review")),
                      );
                    } else {
                      // handle submit logic
                      Navigator.pop(context);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
