import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/common/widgets/custom_button.dart';
import '../../../../core/contsants/colors.dart';
import '../widget/add_new_address.dart';

class CustomerAddressScreen extends StatefulWidget {
  const CustomerAddressScreen({super.key});

  @override
  State<CustomerAddressScreen> createState() => _CustomerAddressScreenState();
}

class _CustomerAddressScreenState extends State<CustomerAddressScreen> {
  List<String> addresses = [
    "201/D, Abc city, Near Def town,\nProvince 400069",
    "12/A, Some street, Main town,\nProvince 400012",
    "45/B, Xyz area, Opp Ghi road,\nProvince 400045",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPinkColor2,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: lightPinkColor2,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: blackColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Address",
            style: TextStyle(
              color: blackColor,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Montserrat',
            ),
          ),
          centerTitle: true,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            /// Address List
            Expanded(
              child: ListView.builder(
                itemCount: addresses.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on, color: yellowColor, size: 28.sp),
                        SizedBox(width: 10.w),

                        /// Address Text
                        Expanded(
                          child: Text(
                            addresses[index],
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w400,
                              color: blackColor,
                            ),
                          ),
                        ),

                        /// Edit & Delete Buttons
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                // Edit logic
                              },
                              icon: const Icon(Icons.edit, color: Colors.grey),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  addresses.removeAt(index); // delete
                                });
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            /// Add New Address Button
            ReusableButton(
              text: "Add New Address",
              onPressed: () async {
                final newAddress = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddAddressScreen()),
                );

                if (newAddress != null && newAddress is String) {
                  setState(() {
                    addresses.add(newAddress); // ✅ add new address
                  });
                }
              },
              backgroundColor: yellowColor,
              textColor: whiteColor,
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
