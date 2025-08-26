import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FilterTabSection extends StatefulWidget {
  const FilterTabSection({super.key});

  @override
  State<FilterTabSection> createState() => _FilterTabSectionState();
}

class _FilterTabSectionState extends State<FilterTabSection>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = ["All", "Near Me", "Rating", "Taste"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {}); // refresh tab selection
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 🔹 Tabs Section
        SizedBox(
          height: 35.h,
          child: Center(
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final isSelected = _tabController.index == index;
                return GestureDetector(
                  onTap: () {
                    _tabController.animateTo(index);
                    setState(() {}); // update selection
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 12.w),
                    padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: isSelected ? yellowColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : blackColor,
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Nexa",
                          color: isSelected ? Colors.black : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        SizedBox(height: 10.h),

        /// 🔹 Tab Content (Bakery Cards)
        SizedBox(
          height: 200.h,
          child: TabBarView(
            controller: _tabController,
            children: tabs.map((tab) => _buildBakeryTab(tab)).toList(),
          ),
        ),
      ],
    );
  }

  /// 🔹 Bakery Card Builder
  Widget _buildBakeryTab(String tab) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      itemCount: 5,
      separatorBuilder: (_, __) => SizedBox(width: 12.w),
      itemBuilder: (context, index) {
        return Stack(
          children: [
            // Cake Image
            Image.asset("assets/images/cakes.png"),

            // Overlay container fully visible at bottom center
            Positioned(
              bottom: 20.h,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 240.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Name of the bakery",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: blackColor,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Montserrat",
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/location.svg",
                            width: 14.w,
                            height: 14.h,
                            color: yellowColor,
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              "Saidpur road Rawalpindi",
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: blackColor,
                                fontFamily: "Montserrat",
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/clock.svg",
                            width: 14.w,
                            height: 14.h,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "10 am - 12 pm",
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: blackColor,
                              fontFamily: "Montserrat",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Rating Badge as Column
            Positioned(
              top: 0,
              right: 10.w,
              child: Container(
                width: 27.w,
                height: 62.h,
                decoration: BoxDecoration(
                  color: lightPinkColor,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(8.r),
                    bottomLeft: Radius.circular(8.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 14),
                    SizedBox(height: 4.h),
                    Text(
                      "4.7",
                      style: TextStyle(
                        color: blackColor,
                        fontFamily: 'Nexa',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
