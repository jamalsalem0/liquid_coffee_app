import 'package:flutter/material.dart';

enum NotificationType { order, promo, info, security }

class NotificationModel {
  final String title;
  final String body;
  final String time;
  final bool isRead;
  final NotificationType type;

  const NotificationModel({
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
    required this.type,
  });

  static List<NotificationModel> dummyNotifications = [
    const NotificationModel(
      title: "Order Confirmed",
      body: "Your order #1209 has been successfully placed. Our barista is working on it!",
      time: "Now",
      isRead: false,
      type: NotificationType.order,
    ),
    const NotificationModel(
      title: "50% Discount!",
      body: "Flash sale on all Cold Brew drinks. Valid until midnight.",
      time: "2h ago",
      isRead: false,
      type: NotificationType.promo,
    ),
    const NotificationModel(
      title: "Account Security",
      body: "Your password was changed successfully from a new device.",
      time: "1d ago",
      isRead: true,
      type: NotificationType.security,
    ),
    const NotificationModel(
      title: "New Feature",
      body: "You can now track your delivery driver in real-time.",
      time: "3d ago",
      isRead: true,
      type: NotificationType.info,
    ),
  ];
}