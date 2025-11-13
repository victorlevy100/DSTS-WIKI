import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class DigimonBasicInfo extends StatelessWidget {
  final DigimonData digimon;
  DigimonBasicInfo({required this.digimon, super.key});

  final Map<String, String> attributeToIcon = {
    'data': 'assets/images/attribute/data.png',
    'vaccine': 'assets/images/attribute/vaccine.png',
    'virus': 'assets/images/attribute/virus.png',
    'free': 'assets/images/attribute/free.png',
    'variable': 'assets/images/attribute/variable.png',
    'unknown': 'assets/images/attribute/unknown.png',
    'no data': 'assets/images/attribute/no_data.png',
  };

  String? _getIconForAttribute(String? attribute) {
    if (attribute == null) return null;
    return attributeToIcon[attribute.toLowerCase()];
  }

  final Map<String, String Function(AppLocalizations)> attributeToL10n = {
    'data': (l10n) => l10n.detailsAttributeData,
    'vaccine': (l10n) => l10n.detailsAttributeVaccine,
    'virus': (l10n) => l10n.detailsAttributeVirus,
    'free': (l10n) => l10n.detailsAttributeFree,
    'variable': (l10n) => l10n.detailsAttributeVariable,
    'unknown': (l10n) => l10n.detailsAttributeUnknown,
    'no data': (l10n) => l10n.detailsAttributeNoData,
  };

  String _getLocalizedAttribute(BuildContext context, String? attribute) {
    if (attribute == null) return '-';
    final l10n = AppLocalizations.of(context)!;
    final fn = attributeToL10n[attribute.toLowerCase()];
    return fn != null ? fn(l10n) : attribute;
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;

    final generation = locale == 'pt'
        ? digimon.generationPt ?? digimon.generation
        : digimon.generation;

    final type = locale == 'pt' ? digimon.typePt ?? digimon.type : digimon.type;

    final basePersonality = locale == 'pt'
        ? digimon.basePersonalityPt ?? digimon.basePersonality
        : digimon.basePersonality;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LargeText(AppLocalizations.of(context)!.detailsTitleBasicInfo),
            const SizedBox(height: 8),
            Row(
              children: [
                MediumText(
                  '${AppLocalizations.of(context)!.detailsAtribute} ${_getLocalizedAttribute(context, digimon.attribute)}',
                  fontSize: 16,
                  height: 1.5,
                ),
                if (_getIconForAttribute(digimon.attribute) != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Image.asset(
                      _getIconForAttribute(digimon.attribute!)!,
                      width: 28,
                      height: 28,
                    ),
                  ),
              ],
            ),
            MediumText(
              '${AppLocalizations.of(context)!.detailsGeneration} ${generation ?? "-"}',
              fontSize: 16,
              height: 1.5,
            ),
            MediumText(
              '${AppLocalizations.of(context)!.detailsType} ${type ?? "-"}',
              fontSize: 16,
              height: 1.5,
            ),
            MediumText(
              '${AppLocalizations.of(context)!.detailsPersonality} ${basePersonality ?? "-"}',
              fontSize: 16,
              height: 1.5,
            ),
          ],
        ),
      ),
    );
  }
}
