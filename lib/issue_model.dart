import 'package:flutter/material.dart';

class Issue {
  final String title;
  final String location;
  final String description;
  final String aiTag;
  final String category;
  final String timeAgo;
  final IconData icon;
  final Color iconBgColor;
  final String? imageUrl; // Add image support

  Issue({
    required this.title,
    required this.location,
    required this.description,
    required this.aiTag,
    required this.category,
    required this.timeAgo,
    required this.icon,
    required this.iconBgColor,
    this.imageUrl,
  });
}