import 'dart:io';
import 'package:flutter/foundation.dart';

class RiderDocumentUploadProvider extends ChangeNotifier {
  File? _riderPhoto;
  File? _license;
  bool isNextClicked=false;
  File? get riderPhoto=> _riderPhoto;
  File? get license => _license;

   void setNextButtonValue(bool nextStatus) {
  isNextClicked = nextStatus;
    notifyListeners();
  }


  void setRiderPhoto(File? file) {
    _riderPhoto = file;
    notifyListeners();
  }

  void setLicense(File? file) {
    _license = file;
    notifyListeners();
  }


  void clearAll() {
    _riderPhoto = null;
    _license = null;
    notifyListeners();
  }
}
