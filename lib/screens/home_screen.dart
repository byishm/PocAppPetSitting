import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/pet_sitter_provider.dart';
import '../widgets/pet_sitter_card.dart';
import '../utils/navigation.dart';
import '../services/api_service.dart';

/// Home screen displaying list of pet sitters
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petSittersAsync = ref.watch(petSittersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.findPetSitter),
      ),
      body: petSittersAsync.when(
        data: (petSitters) {
          if (petSitters.isEmpty) {
            return Center(
              child: Text(AppLocalizations.of(context)!.noPetSitters),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(petSittersProvider);
            },
            child: GridView.builder(
              padding: const EdgeInsets.all(5),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
                childAspectRatio: 0.52,
              ),
              itemCount: petSitters.length,
              itemBuilder: (context, index) {
                final petSitter = petSitters[index];
                return PetSitterCard(
                  petSitter: petSitter,
                  onTap: () {
                    context.push(AppRoutes.petSitterDetailPath(petSitter.id));
                  },
                  onBook: () async {
                    await _handleBooking(context, petSitter.id);
                  },
                );
              },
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
                  ref.invalidate(petSittersProvider);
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
            content: Text(result['message'] as String),
            backgroundColor: Colors.green,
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

