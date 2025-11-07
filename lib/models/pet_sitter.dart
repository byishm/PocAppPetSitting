class PetSitter {
  final String id;
  final String name;
  final String bio;
  final String? photoUrl;
  final double hourlyRate;
  final double rating;

  PetSitter({
    required this.id,
    required this.name,
    required this.bio,
    this.photoUrl,
    required this.hourlyRate,
    required this.rating,
  });

}

