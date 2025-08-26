import 'package:cake_partner_app/src/modules/bakery/notifications/models/notfication_model.dart';
import 'package:flutter/material.dart';

class NotificationProvider with ChangeNotifier {
  final List<NotificationModel> _notifications = [
    NotificationModel(message: "You have a new message", time: "Today at 12:15 am"),
    NotificationModel(message: "Your order has been shipped", time: "Today at 10:00 am"),
    NotificationModel(message: "Reminder: meeting at 3 PM", time: "Yesterday at 2:00 pm"),
    NotificationModel(message: "Cake delivery today", time: "Yesterday at 11:15 am"),
    NotificationModel(message: "Happy Birthday!", time: "2 days ago"),
  ];

  List<NotificationModel> get notifications => _notifications;
}
