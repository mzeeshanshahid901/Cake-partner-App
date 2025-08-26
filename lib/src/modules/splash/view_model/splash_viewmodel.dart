import 'package:flutter/material.dart';
import 'dart:async';
import 'package:cake_partner_app/src/core/routes/routes_name.dart';

class SplashViewModel {
  Future<void> initializeApp(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    if (!context.mounted) return;

    Navigator.of(context).pushNamedAndRemoveUntil(
      RoutesName.onBoarding,
      (route) => false,
    );

  }
}

