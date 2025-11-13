// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get searchTitleAppBar => 'Search';

  @override
  String get modeDarkTooltip => 'Switch to dark';

  @override
  String get modeLightTooltip => 'Switch to light';

  @override
  String get searchHint => 'Search Digimon';

  @override
  String get noResultsSearch => 'Search for a Digimon above';

  @override
  String get favoritesTooltip => 'Favorites';

  @override
  String get dbError => 'Error loading database';

  @override
  String get favoritesTitleAppBar => 'Favorites';

  @override
  String favoritesErrorLoading(String error) {
    return 'Erro: $error';
  }

  @override
  String get favoritesNoData => 'No favorites yet';

  @override
  String detailsErrorLoading(String error) {
    return 'Error loading details\n$error';
  }

  @override
  String get detailsAddFavorite => 'Added to favorites!';

  @override
  String get detailsRemoveFavorite => 'Removed from favorites!';

  @override
  String detailsStatusLevelTitle(String level) {
    return 'Status - Level $level';
  }

  @override
  String get detailsButtonLevel1 => 'Show Lv. 1';

  @override
  String get detailsButtonLevel99 => 'Show Lv. 99';

  @override
  String get detailsTitleColumn1 => 'Attribute';

  @override
  String get detailsTitleColumn2 => 'Value';

  @override
  String get detailsStatusHP => 'HP';

  @override
  String get detailsStatusSP => 'SP';

  @override
  String get detailsStatusATK => 'ATK';

  @override
  String get detailsStatusDEF => 'DEF';

  @override
  String get detailsStatusINT => 'INT';

  @override
  String get detailsStatusSPI => 'SPI';

  @override
  String get detailsStatusSPD => 'SPD';

  @override
  String get detailsTitleAtribute => 'Resistant Attributes:';

  @override
  String get detailsTitleElements => 'Resistant Elements:';

  @override
  String get detailsTitleEvolutions => 'Evolutions:';

  @override
  String get detailsTitleEvolutionRequirements => 'Evolution Requirements:';

  @override
  String get detailsShowLess => 'Show less';

  @override
  String get detailsShowMore => 'Show more';

  @override
  String detailsSource(String url) {
    return 'Source: $url';
  }

  @override
  String get detailsTitleDeDigivolutions => 'De-digivolutions:';

  @override
  String get detailsTitleBasicInfo => 'Basic Information';

  @override
  String get detailsAtribute => 'Attribute:';

  @override
  String get detailsGeneration => 'Generation:';

  @override
  String get detailsType => 'Type:';

  @override
  String get detailsPersonality => 'Personality:';

  @override
  String get detailsData => 'Data';

  @override
  String get detailsVaccine => 'Vaccine';

  @override
  String get detailsVirus => 'Virus';

  @override
  String get detailsDark => 'Dark';

  @override
  String get detailsEarth => 'Earth';

  @override
  String get detailsElec => 'Electric';

  @override
  String get detailsFire => 'Fire';

  @override
  String get detailsIce => 'Ice';

  @override
  String get detailsLight => 'Light';

  @override
  String get detailsNull => 'Null';

  @override
  String get detailsPlant => 'Plant';

  @override
  String get detailsSteel => 'Steel';

  @override
  String get detailsWater => 'Water';

  @override
  String get detailsWind => 'Wind';

  @override
  String get detailsAttributeVaccine => 'Vaccine';

  @override
  String get detailsAttributeData => 'Data';

  @override
  String get detailsAttributeVirus => 'Virus';

  @override
  String get detailsAttributeFree => 'Free';

  @override
  String get detailsAttributeVariable => 'Variable';

  @override
  String get detailsAttributeUnknown => 'Unknown';

  @override
  String get detailsAttributeNoData => 'No Data';

  @override
  String get detailsSymbolHintTitle => 'Symbol Explanations';

  @override
  String get detailsSymbol2xDamage => '2x Damage';

  @override
  String get detailsSymbol1HalfDamage => '1.5x Damage';

  @override
  String get detailsSymbolHalfDamage => '0.5x Damage';

  @override
  String get detailsSymbolNoEffect => 'No Effect';

  @override
  String get detailsSymbolNoDamage => 'No Damage';
}
