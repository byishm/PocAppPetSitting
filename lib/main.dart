import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Secure cache service is ready to use (no initialization needed)
  // FlutterSecureStorage initializes automatically

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
