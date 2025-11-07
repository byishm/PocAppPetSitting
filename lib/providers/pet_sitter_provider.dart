import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet_sitter.dart';
import '../services/api_service.dart';

/// Pet sitters list provider
final petSittersProvider = FutureProvider<List<PetSitter>>((ref) async {
  try {
    return await ApiService.getPetSitters();
  } catch (e) {
    return [];
  }
});

/// Individual pet sitter provider
final petSitterProvider = FutureProvider.family<PetSitter?, String>((ref, id) async {
  try {
    return await ApiService.getPetSitterById(id);
  } catch (e) {
    return null;
  }
});

