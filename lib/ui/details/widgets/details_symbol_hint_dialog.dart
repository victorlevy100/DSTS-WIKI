import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';

class SymbolHintDialog extends StatelessWidget {
  const SymbolHintDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: LargeText(l10n.detailsSymbolHintTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/symbol_explanation/double-damage-icon.png',
                width: 24,
                height: 24,
                color: Theme.of(context).iconTheme.color
              ),
              const SizedBox(width: 8),
              MediumText(l10n.detailsSymbol2xDamage),
            ],
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/symbol_explanation/one-and-half-damage-icon.png',
                width: 24,
                height: 24,
                color: Theme.of(context).iconTheme.color
              ),
              const SizedBox(width: 8),
              MediumText(l10n.detailsSymbol1HalfDamage),
            ],
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/symbol_explanation/half-damage-icon.png',
                width: 24,
                height: 24,
                color: Theme.of(context).iconTheme.color
              ),
              const SizedBox(width: 8),
              MediumText(l10n.detailsSymbolHalfDamage),
            ],
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/symbol_explanation/no-effect-icon.png',
                width: 24,
                height: 24,
                color: Theme.of(context).iconTheme.color
              ),
              const SizedBox(width: 8),
              MediumText(l10n.detailsSymbolNoEffect),
            ],
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/symbol_explanation/no-damage-icon.png',
                width: 24,
                height: 24,
                color: Theme.of(context).iconTheme.color
              ),
              const SizedBox(width: 8),
              MediumText(l10n.detailsSymbolNoDamage),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          child: const Text('Fechar'),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
