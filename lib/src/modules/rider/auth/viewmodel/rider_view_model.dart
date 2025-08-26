// rider_provider.dart
import 'package:cake_partner_app/src/modules/rider/auth/view/models/rider_model.dart';
import 'package:flutter/material.dart';

class RiderProvider extends ChangeNotifier {
  RiderModel _rider = RiderModel(
    name: "Partner Alex",
    id: "#123456",
    earnings: 0,
    profileImage: "assets/images/rider.png",
  );

  RiderModel get rider => _rider;
}
