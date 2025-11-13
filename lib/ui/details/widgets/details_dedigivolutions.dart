import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_dedigivolutions.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';

class DigimonDeDigivolutions extends StatelessWidget {
  final List<DeDigivolutionWithTarget> deDigivolutions;
  const DigimonDeDigivolutions({required this.deDigivolutions, super.key});

  @override
  Widget build(BuildContext context) {
    if (deDigivolutions.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LargeText(AppLocalizations.of(context)!.detailsTitleDeDigivolutions,
            ),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              children: deDigivolutions
                  .map(
                    (d) => Column(
                      children: [
                        if (d.targetImageUrl != null)
                          Image.asset(d.targetImageUrl!, width: 80, height: 80),
                        MediumText(d.targetName ?? '-'),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
