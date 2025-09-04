// lib/models/banner.dart
import 'package:flutter/material.dart';

class PromoBanner {
  final int id;
  final String title;
  final String? subtitle;
  final String? description;
  final String image;
  final String? price;
  final Color? backgroundColor;
  final String? actionUrl;

  PromoBanner({
    required this.id,
    required this.title,
    this.subtitle,
    this.description,
    required this.image,
    this.price,
    this.backgroundColor,
    this.actionUrl,
  });
}
