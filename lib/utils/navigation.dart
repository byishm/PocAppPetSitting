class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String petSitterDetail = '/pet-sitter/:id';
  static const String languageSettings = '/language-settings';

  static String petSitterDetailPath(String id) => '/pet-sitter/$id';
}

