import 'package:cake_partner_app/src/core/routes/routes_export.dart';

class WelcomeViewModel extends ChangeNotifier{
  bool islogin=false;

  void setLoginStatus(bool status) {
    islogin = status;
    notifyListeners();
  }

}