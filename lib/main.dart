import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/core/routes/routes.dart';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';
import 'package:cake_partner_app/src/core/theme/app_theme.dart'; // ✅ Theme imported
import 'package:cake_partner_app/src/modules/auth/view_model/login_view_model.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/usertype_view_model.dart';
import 'package:cake_partner_app/src/modules/auth/view_model/welcome_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/addProduct/view_model/product_provider.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/bank_details_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/document_uploadviewmodel.dart';
import 'package:cake_partner_app/src/modules/bakery/auth/view_model/signup_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/bakeyProfile/viewmodel/user_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/bottomNavBar/viewmodel/bakery_bottom_nav_bar_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/home/view_model/cake_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/notifications/view_model/notification_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/viewmodel/order_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/productDetails/view_model/product_details_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/document_uploadviewmodel.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/rider_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/auth/viewmodel/sign_up_rider_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/bakerymap/viewmodel/map_provider.dart';
import 'package:cake_partner_app/src/modules/rider/bottomNavBar/viewmodel/bakery_bottom_nav_bar_view_model.dart';
import 'package:cake_partner_app/src/modules/rider/orders/viewmodel/rider_order_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BakerySignUpProvider()),
        ChangeNotifierProvider(create: (_) => DocumentUploadProvider()),
        ChangeNotifierProvider(create: (_) => BankDetailsProvider()),
        ChangeNotifierProvider(create: (_) => WelcomeViewModel()),
        ChangeNotifierProvider(create: (_) => CakeProvider()),
        ChangeNotifierProvider(create: (_) => BakeryBottomNavBarProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => ProductDetailsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => RiderSignUpProvider()),
        ChangeNotifierProvider(create: (_) => RiderDocumentUploadProvider()),
        ChangeNotifierProvider(create: (_) => RiderBottomNavBarProvider()),
        ChangeNotifierProvider(create: (_) => RiderProvider()),
        ChangeNotifierProvider(create: (_) => OrderProviderRider()),
        ChangeNotifierProvider(create: (_)=>MapProvider()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => UsertypeViewModel()),
        ChangeNotifierProvider(create: (_) => WelcomeViewModel()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Cake Partner App',
            initialRoute: RoutesName.splashView,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
