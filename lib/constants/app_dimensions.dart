import 'package:flutter/material.dart';

abstract final class AppDimensions {
  static const double spacing4 = 4;
  static const double spacing8 = 8;
  static const double spacing12 = 12;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;
  static const double emptyStateIconSize = 64;

  static const EdgeInsets screenPadding = EdgeInsets.all(spacing16);
  static const EdgeInsets inputContentPadding = EdgeInsets.symmetric(
    horizontal: spacing12,
    vertical: spacing12,
  );
  static const EdgeInsets cardMargin = EdgeInsets.symmetric(
    horizontal: spacing16,
    vertical: spacing4,
  );
  static const EdgeInsets footerPadding = EdgeInsets.fromLTRB(
    spacing16,
    spacing12,
    spacing16,
    spacing16,
  );

  static const BorderRadius cardBorderRadius = BorderRadius.all(
    Radius.circular(8),
  );
}
