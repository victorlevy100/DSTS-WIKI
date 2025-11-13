import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_symbol_hint_dialog.dart';
import 'package:flutter/material.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class DigimonResistances extends StatelessWidget {
  final List<AttributeResistanceData> attributeResistances;
  final List<ElementalResistanceData> elementalResistances;
  DigimonResistances({
    required this.attributeResistances,
    required this.elementalResistances,
    super.key,
  });

String _getLocalizedResistanceAttribute(BuildContext context, String attribute) {
    switch (attribute.toLowerCase()) {
      case 'data':
        return AppLocalizations.of(context)!.detailsData;
      case 'vaccine':
        return AppLocalizations.of(context)!.detailsVaccine;
      case 'virus':
        return AppLocalizations.of(context)!.detailsVirus;
      default:
        return attribute;
    }
  }

final Map<String, String Function(AppLocalizations)> elementTranslations = {
    'dark': (l10n) => l10n.detailsDark,
    'earth': (l10n) => l10n.detailsEarth,
    'elec': (l10n) => l10n.detailsElec,
    'fire': (l10n) => l10n.detailsFire,
    'ice': (l10n) => l10n.detailsIce,
    'light': (l10n) => l10n.detailsLight,
    'null': (l10n) => l10n.detailsNull,
    'plant': (l10n) => l10n.detailsPlant,
    'steel': (l10n) => l10n.detailsSteel,
    'water': (l10n) => l10n.detailsWater,
    'wind': (l10n) => l10n.detailsWind,
  };

final Map<String, String> valueTextToIcon = {
    '2x damage': 'assets/images/symbol_explanation/double-damage-icon.png',
    '1.5x damage': 'assets/images/symbol_explanation/half-damage-icon.png',
    'no effect': 'assets/images/symbol_explanation/no-effect-icon.png',
    '0.5x damage': 'assets/images/symbol_explanation/one-and-half-damage-icon.png',
    'no damage': 'assets/images/symbol_explanation/no-damage-icon.png',
  };

  String? _getIconForValueText(String valueText) {
    return valueTextToIcon[valueText.toLowerCase()];
  }

String _getLocalizedElement(BuildContext context, String element) {
  final l10n = AppLocalizations.of(context)!;
  return elementTranslations[element.toLowerCase()]?.call(l10n) ?? element;
}

final Map<String, String> attributeToIcon = {
    'data': 'assets/images/attribute/data.png',
    'vaccine': 'assets/images/attribute/vaccine.png',
    'virus': 'assets/images/attribute/virus.png',
  };

final Map<String, String> elementToIcon = {
    'dark': 'assets/images/resistances/dark-icon.png',
    'earth': 'assets/images/resistances/earth-icon.png',
    'elec': 'assets/images/resistances/electricity-icon.png',
    'fire': 'assets/images/resistances/fire-icon.png',
    'ice': 'assets/images/resistances/ice-icon.png',
    'light': 'assets/images/resistances/light-icon.png',
    'null': 'assets/images/resistances/null-icon.png',
    'plant': 'assets/images/resistances/plant-icon.png',
    'steel': 'assets/images/resistances/steel-icon.png',
    'water': 'assets/images/resistances/water-icon.png',
    'wind': 'assets/images/resistances/wind-icon.png',
  };

  String? _getIconForElement(String element) {
    return elementToIcon[element.toLowerCase()];
  }

  String? _getIconForAttribute(String attribute) {
    return attributeToIcon[attribute.toLowerCase()];
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LargeText(AppLocalizations.of(context)!.detailsTitleAtribute),
                IconButton(
                  icon: const Icon(Icons.help_outline),
                  tooltip: AppLocalizations.of(context)!.detailsSymbolHintTitle,
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const SymbolHintDialog(),
                    );
                  },
                ),
              ],
            ),
            Center(
              child: Wrap(
                spacing: 8,
                alignment: WrapAlignment.center,
                children: attributeResistances
                    .map(
                      (e) => Chip(label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_getIconForAttribute(e.attribute) != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Image.asset(
                                  _getIconForAttribute(e.attribute)!,
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                          MediumText(
                              '${_getLocalizedResistanceAttribute(context, e.attribute)}:',
                              fontSize: 16,
                            ),
                          if (_getIconForValueText(e.valueText) != null)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: Image.asset(
                                _getIconForValueText(e.valueText)!,
                                width: 25,
                                height: 25,
                                color: Theme.of(context).iconTheme.color,
                              ),
                            ),
                          
                        ],
                        
                      )),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
            LargeText(AppLocalizations.of(context)!.detailsTitleElements),
            Center(
              child: Wrap(
                spacing: 8,
                alignment: WrapAlignment.center,
                  children: elementalResistances
                      .map(
                      (e) => Chip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_getIconForElement(e.element) != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Image.asset(
                                  _getIconForElement(e.element)!,
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                            MediumText(
                              '${_getLocalizedElement(context, e.element)}:',
                              fontSize: 16,
                            ),
                            if (_getIconForValueText(e.valueText) != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Image.asset(
                                  _getIconForValueText(e.valueText)!,
                                  width: 25,
                                  height: 25,
                                  color: Theme.of(context).iconTheme.color,
                                ),
                              ),
                            // Se quiser mostrar o texto também:
                            // Text(e.valueText),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
