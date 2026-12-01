
import 'package:flutter/material.dart';

enum SourceType {
  builtIn,
  custom,
}

class SourceModel {
  final String id;
  final String name;
  final String url;

  final IconData icon;
  final List<Color> iconGradientColors;

  final SourceType type;

  // True when a compatible extension is installed
  // and can fetch books and chapters from this source.
  final bool isExtensionInstalled;

  const SourceModel({
    required this.id,
    required this.name,
    required this.url,
    required this.icon,
    required this.iconGradientColors,
    required this.type,
    this.isExtensionInstalled = false,
  });
}
