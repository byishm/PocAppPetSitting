import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class LanguageSettingsScreen extends ConsumerWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.languageSettings),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              AppLocalizations.of(context)!.selectPreferredLanguage,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          RadioListTile<Locale>(
            title: Row(
              children: [
                const Text('🇬🇧 English'),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.english),
              ],
            ),
            value: const Locale('en'),
            groupValue: currentLocale,
            onChanged: (Locale? value) {
              if (value != null) {
                ref.read(languageProvider.notifier).setLanguage(value);
              }
            },
          ),
          RadioListTile<Locale>(
            title: Row(
              children: [
                const Text('🇫🇷 French'),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.french),
              ],
            ),
            value: const Locale('fr'),
            groupValue: currentLocale,
            onChanged: (Locale? value) {
              if (value != null) {
                ref.read(languageProvider.notifier).setLanguage(value);
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              AppLocalizations.of(context)!.languageAppliedInstantly,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

