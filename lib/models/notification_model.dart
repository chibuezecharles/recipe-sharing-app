import 'package:flutter/material.dart';

class NotificationModel {
  final String icon;
  final String text;
  final Color backgroundColor;
  final bool isRead;

  NotificationModel({
    required this.icon,
    required this.text,
    required this.backgroundColor,
    this.isRead = false,
  });
}
