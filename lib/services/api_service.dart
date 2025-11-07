import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/pet_sitter.dart';
import '../utils/constants.dart';

/// API service for fetching data from backend
class ApiService {
  static const String baseUrl = 'https://private-242670-petsitterlist.apiary-mock.com';
  static const String petSittersEndpoint = '/petsitters';

  // Simulate network delay
  static Future<T> _delay<T>(T Function() callback) async {
    await Future.delayed(Duration(milliseconds: AppConstants.networkDelayMs));
    return callback();
  }

  // Mock user data
  static final Map<String, dynamic> _mockUser = {
    'id': 'user_1',
    'email': AppConstants.mockEmail,
    'name': 'Barry Allen',
    'bio':
        'Dog lover searching for a caring and trustworthy sitter for my golden retriever, Max loves long walks and endless games of fetch!',
    'photoUrl': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbJ6VzuucFUDV6-orQdQdbzOEUVrVTiiPg3A&s",
    'maxBudget': 30.0,
  };

  /// Mock login authentication
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    return _delay(() {
      // Simulate login validation
      if (email == AppConstants.mockEmail &&
          password == AppConstants.mockPassword) {
        return {
          'success': true,
          'token': AppConstants.mockToken,
          'userId': _mockUser['id'],
        };
      } else {
        throw Exception('Invalid credentials');
      }
    });
  }

  /// Get all pet sitters from API
  static Future<List<PetSitter>> getPetSitters() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$petSittersEndpoint'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        final dataList = jsonData['data'] as List<dynamic>;

        return dataList.map((json) {
          final item = json as Map<String, dynamic>;
          // Convert API format to PetSitter model
          final firstName = item['firstName'] as String;
          final lastName = item['lastName'] as String;
          final name = '$firstName $lastName';
          
          return PetSitter(
            id: item['id'] as String,
            name: name,
            bio: item['description'] as String,
            photoUrl: item['photoUrl'] as String?,
            hourlyRate: (item['pricePerHour'] as num).toDouble(),
            rating: AppConstants.defaultRating,
          );
        }).toList();
      } else {
        throw Exception('Failed to load pet sitters: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback to mock data if API fails
      return _getMockPetSitters();
    }
  }

  /// Get a specific pet sitter by ID
  static Future<PetSitter> getPetSitterById(String id) async {
  final petSitters = await getPetSitters();
  return petSitters.firstWhere(
    (s) => s.id == id,
    orElse: () => throw Exception('Pet sitter not found'),
  );
}

  /// Get user profile
  static Future<User> getUserProfile(String userId) async {
    return _delay(() {
      return User.fromJson(_mockUser);
    });
  }

  /// Mock booking a pet sitter
  static Future<Map<String, dynamic>> bookPetSitter(
    String petSitterId,
    String userId,
  ) async {
    return _delay(() {
      // Simulate booking process
      return {
        'success': true,
        'bookingId': 'booking_${DateTime.now().millisecondsSinceEpoch}',
        'message': 'Booking confirmed successfully!',
      };
    });
  }

  /// Fallback mock pet sitters if API fails
  static List<PetSitter> _getMockPetSitters() {
    return [
      PetSitter(
        id: '1',
        name: 'Sarah Johnson',
        bio:
            'Experienced pet sitter with 5+ years of caring for dogs and cats. I love spending time with pets and ensuring they feel comfortable and happy.',
        photoUrl: null,
        hourlyRate: 25.0,
        rating: 4.8,
      ),
      PetSitter(
        id: '2',
        name: 'Mike Chen',
        bio:
            'Professional pet care specialist. I have experience with all types of pets including birds, reptiles, and small mammals.',
        photoUrl: null,
        hourlyRate: 30.0,
        rating: 4.9,
      ),
    ];
  }
}

