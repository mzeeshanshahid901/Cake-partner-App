import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/contsants/image_constant.dart';
import '../../../../core/routes/routes_name.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _onboardingPages = [
    const OnboardingPage(
      title: 'YOUR NEXT TREAT\n STARTS HERE',
      description: 'Browse delicious cakes and traditional sweets\n from your favorite local bakeries – fresh, festive,\n and made to melt hearts.',
      imagePath: ImageConstant.slide1Icon,
    ),
    const OnboardingPage(
      title: 'FOUND YOUR FAVORITES?\nJUST TAP!',
      description: 'Add your perfect picks to the cart in seconds –\n no waiting, no lines, just pure indulgence on\n demand.',

      imagePath: ImageConstant.slide2Icon,
    ),
    const OnboardingPage(
      title: 'SWEETNESS AT YOUR\n DOORSTEP',
      description: 'Fast, fresh delivery right to you. Whether it\'s a \ncelebration or a sweet surprise – we\'ve got you\n covered.',
      imagePath: ImageConstant.slide3Icon,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Page View for onboarding screens
          PageView.builder(
            controller: _pageController,
            itemCount: _onboardingPages.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (_, index) {
              return _onboardingPages[index];
            },
          ),

          // Bottom controls
          Positioned(
            bottom: 40.h,
            left: 24.w,
            right: 24.w,
            child: Column(
              children: [
              // Line indicator
              Container(
              height: 4.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
              child: Align(
                alignment: _currentPage == 0
                    ? Alignment.centerLeft
                    : _currentPage == _onboardingPages.length - 1
                    ? Alignment.centerRight
                    : Alignment.center,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _currentPage == 0 || _currentPage == _onboardingPages.length - 2
                      ? MediaQuery.of(context).size.width * 0.30
                      : MediaQuery.of(context).size.width * 0.30,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: yellowColor,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
            ),

            SizedBox(height: 34.h),

            // Skip and Next buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Skip button
                TextButton(
                  onPressed: () {
                Navigator.pushReplacementNamed(
                context, RoutesName.customerSignup);
                },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: blackColor,
                      fontFamily: 'Nexa',
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),

                // Next/Get Started button

                SizedBox(
                  width: 165.w,
                  height: 44.h,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage ==
                          _onboardingPages.length - 1) {
                        // Navigate to welcomeCustomer
                        Navigator.pushReplacementNamed(
                            context, RoutesName.welcomeView);
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: yellowColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.r),
                      ),

                    ),
                    child: Text(
                        'Next',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: whiteColor,
                        fontFamily: 'Nexa',
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  ),
                ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: Image.asset(
              imagePath,
            ),
          ),

          // Title text
          Text(
            title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: blackColor,
              fontFamily: 'Nexa',
              height: 1.3,
            ),
          ),

          SizedBox(height: 16.h),

          // Description text
          Text(
            description,
            style: TextStyle(
              fontSize: 14.sp,
              color: blackColor,
              fontFamily: 'Nexa',
              height: 1.5,
            ),
          ),

          SizedBox(height: 180.h), // Space for buttons at bottom
        ],
      ),
    );
  }
}