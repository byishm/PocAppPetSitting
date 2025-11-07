class User {
  final String id;
  final String email;
  final String name;
  final String bio;
  final String? photoUrl;
  final double maxBudget;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.bio,
    this.photoUrl,
    required this.maxBudget,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String,
      photoUrl: json['photoUrl'] as String?,
      maxBudget: (json['maxBudget'] as num).toDouble(),
    );
  }
}

