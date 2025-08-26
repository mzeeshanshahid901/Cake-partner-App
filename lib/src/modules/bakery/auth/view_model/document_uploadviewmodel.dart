import 'dart:io';
import 'package:flutter/foundation.dart';

class DocumentUploadProvider extends ChangeNotifier {
  File? _bakeryLogo;
  File? _license;
  File? _cnic;
  bool isNextClicked=false;
  File? get bakeryLogo => _bakeryLogo;
  File? get license => _license;
  File? get cnic => _cnic;

   void setNextButtonValue(bool nextStatus) {
  isNextClicked = nextStatus;
    notifyListeners();
  }


  void setBakeryLogo(File? file) {
    _bakeryLogo = file;
    notifyListeners();
  }

  void setLicense(File? file) {
    _license = file;
    notifyListeners();
  }

  void setCnic(File? file) {
    _cnic = file;
    notifyListeners();
  }

  void clearAll() {
    _bakeryLogo = null;
    _license = null;
    _cnic = null;
    notifyListeners();
  }
}
