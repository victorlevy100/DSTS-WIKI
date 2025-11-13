import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/image_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/dao/details_evolutions_dao.dart';
import 'package:go_router/go_router.dart';

class DigimonEvolutions extends StatelessWidget {
  final List<EvolutionWithTarget> evolutions;
  const DigimonEvolutions({required this.evolutions, super.key});

  @override
  Widget build(BuildContext context) {
    if (evolutions.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LargeText(AppLocalizations.of(context)!.detailsTitleEvolutions),
            ...evolutions.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: InkWell(
                  onTap: e.target != null
                      ? () {
                          context.push('/details/${e.target!.id}');
                        }
                      : null,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (e.targetImageUrl != null)
                        DigimonImage(
                          imageUrl: e.targetImageUrl!,
                          width: 80,
                          height: 100,
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MediumText(
                              e.targetName ?? '-',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            MediumText(
                              Localizations.localeOf(context).languageCode == 'pt'
                                  ? (e.requirementPt ?? e.requirement ?? '-')
                                  : (e.requirement ?? '-'),
                              fontSize: 16,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
