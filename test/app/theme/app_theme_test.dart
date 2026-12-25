import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stardew_valley_life_log_app/app/theme/app_theme.dart';

void main() {
  test('浅色与深色主题亮度与配色正确', () {
    expect(AppTheme.light.brightness, Brightness.light);
    expect(AppTheme.dark.brightness, Brightness.dark);
    expect(AppTheme.light.colorScheme.brightness, Brightness.light);
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(
      AppTheme.light.colorScheme.primary,
      isNot(AppTheme.dark.colorScheme.primary),
    );
  });
}
