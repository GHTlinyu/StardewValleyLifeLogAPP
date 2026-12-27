import 'package:flutter/material.dart';

/// 应用主题定义。
abstract final class AppTheme {
  /// 主题种子色。
  static const Color seedColor = Color(0xFF2E7D32);

  /// 浅色主题。
  static ThemeData get light =>
      ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: seedColor));

  /// 深色主题。
  static ThemeData get dark => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    ),
  );
}
