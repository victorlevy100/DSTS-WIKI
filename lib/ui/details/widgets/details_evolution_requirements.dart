import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolution_requirement_dao.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/image_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';

class DigimonEvolutionRequirements extends StatelessWidget {
  final List<EvolutionRequirementWithTarget> requirements;
  const DigimonEvolutionRequirements({required this.requirements, super.key});

  @override
  Widget build(BuildContext context) {
    if (requirements.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LargeText(AppLocalizations.of(context)!.detailsTitleEvolutionRequirements),
            ...requirements.map(
              (r) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (r.targetImageUrl != null)
                      DigimonImage(
                        imageUrl: r.targetImageUrl!,
                        width: 80,
                        height: 100,
                      ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MediumText(
                            r.targetName ?? '-',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          MediumText(
                            Localizations.localeOf(context).languageCode == 'pt'
                                ? r.rawTextPt
                                : r.rawText,
                            fontSize: 16,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
