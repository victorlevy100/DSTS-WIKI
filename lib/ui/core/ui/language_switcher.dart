import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/locale_notifier.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return Material(
      color: Colors.transparent,
      child: PopupMenuButton<Locale>(
        position: PopupMenuPosition.under,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: const Locale('en'),
            child: SizedBox(
              width: 100,
              child: const Text('English', style: TextStyle(fontSize: 14)),
            ),
          ),
          PopupMenuItem(
            value: const Locale('pt'),
            child: SizedBox(
              width: 100,
              child: const Text(
                'Português (BR)',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
        onSelected: (Locale newLocale) {
          ref.read(localeProvider.notifier).setLocale(newLocale);
        },
        child: Container(
          height: 34,
          width: 75,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.language, size: 20, color: Colors.white),
              const SizedBox(width: 4),
              MediumText(
                locale.languageCode == 'pt' ? 'PT' : 'EN',
                style: const TextStyle(fontSize: 13, color: Colors.white),
              ),
              const Icon(Icons.arrow_drop_down, size: 16, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
