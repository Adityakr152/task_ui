import 'package:flutter/material.dart';

class PhotoModel {
  final String label;
  final String time;
  final String title;
  final String capturedBy;
  final Color placeholderColor;

  const PhotoModel({
    required this.label,
    required this.time,
    required this.title,
    required this.capturedBy,
    required this.placeholderColor,
  });
}