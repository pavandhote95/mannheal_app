import 'package:flutter/material.dart';

class CarePlan {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String duration;
  final List<String> features;
  final String price;

  CarePlan({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.duration,
    required this.features,
    required this.price,
  });
}
