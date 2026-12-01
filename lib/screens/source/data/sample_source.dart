
import 'package:flutter/material.dart';

import 'models/source_model.dart';

const List<SourceModel> sampleSources = [
  SourceModel(
    id: 'source_001',
    name: 'Novel World',
    url: 'https://novelworld.example',
    icon: Icons.auto_stories_rounded,
    iconGradientColors: [
      Color(0xFF8B5CF6),
      Color(0xFF4C1D95),
    ],
    type: SourceType.builtIn,
    isExtensionInstalled: true,
  ),

  SourceModel(
    id: 'source_002',
    name: 'Story Haven',
    url: 'https://storyhaven.example',
    icon: Icons.menu_book_rounded,
    iconGradientColors: [
      Color(0xFFEC4899),
      Color(0xFF9D174D),
    ],
    type: SourceType.builtIn,
    isExtensionInstalled: true,
  ),

  SourceModel(
    id: 'source_003',
    name: 'Fantasy Library',
    url: 'https://fantasylibrary.example',
    icon: Icons.auto_awesome_rounded,
    iconGradientColors: [
      Color(0xFF0EA5E9),
      Color(0xFF1E40AF),
    ],
    type: SourceType.builtIn,
    isExtensionInstalled: false,
  ),

  SourceModel(
    id: 'source_004',
    name: 'My Custom Source',
    url: 'https://mycustomsource.example',
    icon: Icons.language_rounded,
    iconGradientColors: [
      Color(0xFF10B981),
      Color(0xFF065F46),
    ],
    type: SourceType.custom,
    isExtensionInstalled: false,
  ),
];
