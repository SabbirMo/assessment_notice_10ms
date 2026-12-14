import 'package:flutter/material.dart';

abstract final class AppLocale {
  static const en = Locale('en');
  static const bn = Locale('bn');
  static const supportedLocales = [en, bn];
  static const translationsPath = 'assets/translations';
}
