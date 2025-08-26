import 'package:animations/animations.dart';
import 'package:cake_partner_app/src/modules/bakery/addProduct/view/add_product.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view/bank_details_screen.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view/sign_up_document.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view/signup_screen.dart';
import 'package:cake_partner_app/src/modules/bakery/bakeyProfile/view/edit_bakery_profile.dart';
import 'package:cake_partner_app/src/modules/bakery/bottomNavBar/view/botom_nav_bar_bakery.dart';
import 'package:cake_partner_app/src/modules/bakery/notifications/view/notification_screen.dart';
import 'package:cake_partner_app/src/modules/bakery/productDetails/view/product_details.dart';
import 'package:cake_partner_app/src/modules/customer/auth/view/Customer_signup.dart';
import 'package:cake_partner_app/src/modules/customer/bottomNavBar/view/bottom_nav_bar_customer.dart';
import 'package:cake_partner_app/src/modules/customer/customerpayment/view/payment_method.dart';
import 'package:cake_partner_app/src/modules/customer/ordertracking/view/order_tracking.dart';
import 'package:cake_partner_app/src/modules/rider/auth/view/sign_up_rider_screen.dart';
import 'package:cake_partner_app/src/modules/rider/auth/view/upload_rider_docments.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/sign_up_rider_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/view/bakery_map.dart';
import 'package:cake_partner_app/src/modules/rider/bottomNavBar/view/botom_nav_bar_bakery.dart';
import 'package:cake_partner_app/src/modules/rider/orders/models/order_model.dart';
import 'package:cake_partner_app/src/modules/rider/payment/view/payment_screen.dart';
import 'package:cake_partner_app/src/modules/rider/ridersupport/view/faq_account.dart';
import 'package:cake_partner_app/src/modules/rider/ridersupport/view/rider_support.dart';
import 'package:flutter/material.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/modules/auth/view/login_screen.dart';
import 'package:cake_partner_app/src/modules/auth/view/otp_screen.dart';
import 'package:cake_partner_app/src/modules/auth/view/usertype.dart';
import 'package:cake_partner_app/src/modules/auth/view/welcome_screen.dart';
import 'package:cake_partner_app/src/modules/splash/view/splash_index.dart';

import '../../modules/customer/bakeydetails/ProductDetails/View/ProdctDetails.dart';
import '../../modules/customer/bakeydetails/view/bakery_details_screen.dart';
import '../../modules/customer/checkout/view/CheckOut.dart';
import '../../modules/customer/customeraddress/view/cutomer_address.dart';
import '../../modules/customer/customerprofile/view/edit_profile.dart';
import '../../modules/customer/customerreview/view/customer_review.dart';
import '../../modules/customer/slidercustomer/view/Onboarding.dart';
import '../../modules/rider/ridersupport/view/terms&Conditions.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;

    switch (settings.name) {
      case RoutesName.splashView:
        page = SplashScreen();
        break;
      case RoutesName.welcomeView:
        page = WelcomeScreen();
        break;
      case RoutesName.loginView:
        page = LoginScreen();
        break;
      case RoutesName.otpScreen:
        page = OTPScreen();
        break;
      case RoutesName.userType:
        page = SelectUserType();
        break;
      case RoutesName.signUpScreenBakery:
        page = SignUpScreenBakery();
        break;
      case RoutesName.bakerySignUpdocument:
        page = BakerySignUpdocument();
        break;
      case RoutesName.bankDetailsScreen:
        page = BankDetailsScreen();
        break;
      case RoutesName.editBakeryProfileScreen:
        page = EditBakeryProfileScreen();
        break;
      case RoutesName.bottomNavigationBar:
        page = BakeryBottomNavBarScreen();
        break;
      case RoutesName.notificationScreen:
        page = NotificationScreen();
        break;
      case RoutesName.addProduct:
        page = AddProductScreen();
        break;
      case RoutesName.productDetails:
        page = ProductDetailScreen();
        break;
      case RoutesName.signUpScreenRider:
        page = SignUpScreenRider();
        break;
      case RoutesName.riderSignUpdocument:
        page = RiderSignUpdocument();
        break;
      case RoutesName.roiderBottomNavBarScreen:
        page = RoiderBottomNavBarScreen();
        break;
      case RoutesName.bakeryMapScreen:
        final order = settings.arguments as OrderModel;
        page = BakeryMapScreen(order: order);
        break;
      case RoutesName.faqAccount:
        final order = settings.arguments as OrderModel;
        page = FAQScreen();
      case RoutesName.termsconditons:
        final order = settings.arguments as OrderModel;
        page = TermsAndConditionsScreen();
        break;
      case RoutesName.termsconditons:
        final order = settings.arguments as OrderModel;
        page = SupportScreen();
        break;
      case RoutesName.onBoarding:
        page = OnboardingScreen();
        break;
      case RoutesName.customerSignup:
        page = SignUpScreenCustomer();
        break;
      case RoutesName.bottomNavigationBarCustomer:
        page = CustomerBottomNavBarScreen();
        break;
      case RoutesName.checkOut:
        page = CheckoutScreen();
        break;
      case RoutesName.customerpayment:
        page = CustomerPayment();
        break;
      case RoutesName.ordertracking:
        page = OrderTrackingScreen();
        break;
      case RoutesName.customereditprofile:
        page = CustomerEditProfileScreen();
        break;
      case RoutesName.customeraddress:
        page = CustomerAddressScreen();
        break;
      case RoutesName.customerBakeryDetails:
        page =BakeryDetailsScreen(title: '', image: '',);
        break;
      case RoutesName.ProductDetailsScreen:
        page = ProductDetailsScreen();
        break;
      case RoutesName.customerreview:
        page = CustomerReview();
        break;
     case RoutesName.paymentScreen:
      final args = settings.arguments;
      if (args is OrderModel) {
        print("Received args: ${settings.arguments.runtimeType}");
        page = PaymentScreen(order: args);
      } else {
        page = const Scaffold(
          body: Center(
            child: Text("Order data not found"),
          ),
        );
      }
      break;
      default:
        page = Scaffold(body: Center(child: Text('No route defined')));
    }

    return _fadeThroughRoute(page);
  }

  static PageRouteBuilder _fadeThroughRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 600),
      reverseTransitionDuration: const Duration(milliseconds: 800),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeThroughTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          child: child,
        );
      },
    );
  }
}
