import 'package:flutter/material.dart';

/// Shared visual design tokens for Escapora screens (UI styling only).
abstract final class AppColors {
  // Canvas & Surfaces (Obsidian Black-Dark)
  static const Color background = Color(0xFF050507);
  static const Color backgroundDeep = Color(0xFF020203);
  static const Color surface = Color(0xFF0C0C10);
  static const Color surfaceElevated = Color(0xFF14141A);
  static const Color surfaceGlass = Color(0xD90B0B0F);
  static const Color surfaceInput = Color(0xFF0E0E13);

  // Borders & Dividers
  static const Color borderSubtle = Color(0xFF1E1E26);
  static const Color borderMedium = Color(0xFF2B2B36);
  static const Color borderAccent = Color(0xFF673E7A);

  // Brand Accents
  static const Color accent = Color(0xFFD075E2);
  static const Color accentBright = Color(0xFFEBB4F8);
  static const Color accentDeep = Color(0xFF4B245C);
  static const Color accentContainer = Color(0xFF211429);

  // Typography
  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFFA6A6B2);
  static const Color textMuted = Color(0xFF6E6E7B);

  // Semantic Status
  static const Color statusReading = Color(0xFFC882EC);
  static const Color statusCompleted = Color(0xFF5CD6A3);
  static const Color statusNotStarted = Color(0xFF9C9CA8);
  static const Color statusWarning = Color(0xFFFBBF24);
}

abstract final class AppLayout {
  static const double horizontalPadding = 20;
  static const double maxContentWidth = 760;
  static const double cardRadius = 18;
  static const double controlRadius = 16;
  static const double sectionSpacing = 22;
}

abstract final class AppDecorations {
  static BoxDecoration card({
    Color? borderColor,
    double radius = AppLayout.cardRadius,
    bool elevated = false,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: elevated
            ? const [
                Color(0xFF15151C),
                Color(0xFF0C0C10),
              ]
            : const [
                Color(0xFF101015),
                Color(0xFF0A0A0E),
              ],
      ),
      border: Border.all(
        color: borderColor ?? AppColors.borderSubtle,
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.45),
          blurRadius: elevated ? 22 : 14,
          offset: const Offset(0, 8),
        ),
        if (elevated)
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.05),
            blurRadius: 24,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
      ],
    );
  }

  static BoxDecoration actionSquareButton() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(AppLayout.controlRadius),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF281833),
          Color(0xFF16121C),
        ],
      ),
      border: Border.all(
        color: AppColors.borderAccent.withValues(alpha: 0.65),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

/// Unified black-dark atmospheric backdrop shared across Home, Library, and Sources.
class AppAmbientBackground extends StatelessWidget {
  final Widget child;

  const AppAmbientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: ColoredBox(color: AppColors.background),
        ),
        Positioned(
          top: -150,
          right: -110,
          child: IgnorePointer(
            child: Container(
              width: 340,
              height: 340,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withValues(alpha: 0.06),
                    AppColors.accent.withValues(alpha: 0.015),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -140,
          left: -120,
          child: IgnorePointer(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF5B21B6).withValues(alpha: 0.045),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

/// Centers content cleanly on wider viewports while staying full-width on phones.
class ResponsiveContentContainer extends StatelessWidget {
  final Widget child;

  const ResponsiveContentContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppLayout.maxContentWidth,
        ),
        child: child,
      ),
    );
  }
}
