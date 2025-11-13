import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/themes/app_color.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/data/db/app_database.dart';

class DigimonStats extends StatelessWidget {
  final Stat? stats;
  final bool showLv99;
  final VoidCallback onToggle;
  final bool hasLv1;
  final bool hasLv99;

  const DigimonStats({
    this.stats,
    required this.showLv99,
    required this.onToggle,
    this.hasLv1 = false,
    this.hasLv99 = false,
    super.key,
  });

  Widget _statCell(String text, {bool isHeader = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(color: isHeader ? DstsweColor.primaryColor : null),
      child: MediumText(
        text,
        align: TextAlign.center,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (stats == null) return const SizedBox.shrink();
    final canToggle = hasLv1 && hasLv99;
    return SafeArea(
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  LargeText(AppLocalizations.of(context)!.detailsStatusLevelTitle(stats!.level.toString())),
                  const Spacer(),
                  if (canToggle)
                    ElevatedButton(
                      onPressed: onToggle,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DstsweColor.primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 2,
                      ),
                      child: MediumText(
                        showLv99 ? AppLocalizations.of(context)!.detailsButtonLevel1 : AppLocalizations.of(context)!.detailsButtonLevel99,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12),
              Table(
                border: TableBorder.all(color: Colors.grey.shade300),
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: Colors.blue.shade50),
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsTitleColumn1, isHeader: true),
                      _statCell(AppLocalizations.of(context)!.detailsTitleColumn2, isHeader: true),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusHP),
                      _statCell('${stats!.hp ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusSP),
                      _statCell('${stats!.sp ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusATK),
                      _statCell('${stats!.atk ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusDEF),
                      _statCell('${stats!.def ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusINT),
                      _statCell('${stats!.intStat ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusSPI),
                      _statCell('${stats!.spi ?? "-"}'),
                    ],
                  ),
                  TableRow(
                    children: [
                      _statCell(AppLocalizations.of(context)!.detailsStatusSPD),
                      _statCell('${stats!.spd ?? "-"}'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
