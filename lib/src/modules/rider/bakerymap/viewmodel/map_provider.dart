import 'package:flutter/widgets.dart';

class MapProvider with ChangeNotifier{
   bool _isDeleivered =false;
    bool get isDeleivered => _isDeleivered;
    
  void updateIsDeleivered(bool value) {
    _isDeleivered = value;
    notifyListeners();
  }

}