import 'package:flutter/material.dart';

class ExpansionTileData {
  final String title;
  final String description;
  final Color titleBgColor;
  final bool initiallyExpanded;

  ExpansionTileData({
    required this.title,
    required this.description,
    required this.titleBgColor,
    this.initiallyExpanded = false,
  });
}
