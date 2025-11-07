import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/secure_cache_service.dart';
import '../utils/constants.dart';

/// Language provider to manage app locale
class LanguageNotifier extends StateNotifier<Locale> {
  LanguageNotifier() : super(const Locale('en')) {
    _initializeLocale();
  }

  /// Initialize locale from cache or device settings
  Future<void> _initializeLocale() async {
    final savedLanguage = await SecureCacheService.getString(AppConstants.languageKey);
    if (savedLanguage != null && (savedLanguage == 'en' || savedLanguage == 'fr')) {
      state = Locale(savedLanguage);
      return;
    }
    
    // Default to device locale if available, otherwise English
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    if (deviceLocale.languageCode == 'fr' || deviceLocale.languageCode == 'en') {
      state = Locale(deviceLocale.languageCode);
    } else {
      state = const Locale('en');
    }
  }

  /// Change app language
  Future<void> setLanguage(Locale locale) async {
    state = locale;
    await SecureCacheService.setString(AppConstants.languageKey, locale.languageCode);
  }
}

/// Language provider
final languageProvider = StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  return LanguageNotifier();
});

