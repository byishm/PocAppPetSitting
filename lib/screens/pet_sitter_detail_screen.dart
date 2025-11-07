import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/pet_sitter_provider.dart';
import '../widgets/custom_button.dart';
import '../theme/colors.dart';
import '../services/api_service.dart';

/// Pet sitter detail screen
class PetSitterDetailScreen extends ConsumerWidget {
  final String petSitterId;

  const PetSitterDetailScreen({
    super.key,
    required this.petSitterId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petSitterAsync = ref.watch(petSitterProvider(petSitterId));

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.petSitterDetails),
      ),
      body: petSitterAsync.when(
        data: (petSitter) {
          if (petSitter == null) {
            return Center(
              child: Text(AppLocalizations.of(context)!.petSitterNotFound),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Profile photo
                Container(
                  height: 250,
                  color: AppColors.primaryLight,
                  child: Center(
                    child: petSitter.photoUrl != null
                        ? Image.network(
                            petSitter.photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.pets,
                                size: 100,
                                color: Colors.white,
                              );
                            },
                          )
                        : const Icon(
                            Icons.pets,
                            size: 100,
                            color: Colors.white,
                          ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              petSitter.name,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: AppColors.rateColor,
                                size: 24,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${petSitter.rating}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Hourly rate
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.hourlyRate,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '\$${petSitter.hourlyRate.toStringAsFixed(2)}/${AppLocalizations.of(context)!.perHour}',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Bio
                      Text(
                        AppLocalizations.of(context)!.about,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        petSitter.bio,
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      // Book button
                      const SizedBox(height: 8),
                      CustomButton(
                        text: AppLocalizations.of(context)!.bookNow,
                        onPressed: () async {
                          await _handleBooking(context, petSitter.id);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text('${AppLocalizations.of(context)!.error}: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(petSitterProvider(petSitterId));
                },
                child: Text(AppLocalizations.of(context)!.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleBooking(
    BuildContext context,
    String petSitterId,
  ) async {
    try {
      final result = await ApiService.bookPetSitter(petSitterId, 'user_1');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.bookingConfirmed),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)!.error}: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

