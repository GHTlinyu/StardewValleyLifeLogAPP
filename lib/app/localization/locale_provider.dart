import 'dart:ui' show Locale;

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 默认应用语言：简体中文。
const Locale defaultAppLocale = Locale('zh');

/// 应用语言状态：默认中文，可在「老乡」页切换支持的语言。
final NotifierProvider<LocaleNotifier, Locale> localeProvider =
    NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);

/// 应用语言控制器。
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => defaultAppLocale;

  /// 设置应用语言。
  void setLocale(Locale locale) {
    state = locale;
  }
}
