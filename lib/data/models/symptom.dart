import 'package:flutter/material.dart';

class Symptom {
  const Symptom({
    required this.code,
    required this.title,
    required this.imageAsset,
    this.icon,

    
  });

  final String code;
  final String title;
  final String imageAsset;

  final IconData? icon;
}
