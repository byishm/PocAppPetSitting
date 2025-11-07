import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import 'auth_provider.dart';

/// User provider
final userProvider = FutureProvider<User?>((ref) async {
  final authState = ref.watch(authProvider);
  final userId = authState.userId;

  if (userId == null) {
    return null;
  }

  try {
    return await ApiService.getUserProfile(userId);
  } catch (e) {
    return null;
  }
});

