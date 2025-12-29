import 'package:flutter/foundation.dart';

class LangService {
  // بديل Provider: ValueNotifier
  static final ValueNotifier<String> langCode = ValueNotifier<String>('en');

  static void setLang(String code) {
    langCode.value = (code == 'ar') ? 'ar' : 'en';
  }

  static String tr(String ar, String en) {
    return langCode.value == 'ar' ? ar : en;
  }
}
