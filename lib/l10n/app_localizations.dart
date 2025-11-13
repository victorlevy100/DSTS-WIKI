import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt')
  ];

  /// AppBar title on the search screen
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitleAppBar;

  /// Tooltip for the button that switches to dark mode
  ///
  /// In en, this message translates to:
  /// **'Switch to dark'**
  String get modeDarkTooltip;

  /// Tooltip for the button that switches to light mode
  ///
  /// In en, this message translates to:
  /// **'Switch to light'**
  String get modeLightTooltip;

  /// Hint text in the search field
  ///
  /// In en, this message translates to:
  /// **'Search Digimon'**
  String get searchHint;

  /// Text shown when there are no search results
  ///
  /// In en, this message translates to:
  /// **'Search for a Digimon above'**
  String get noResultsSearch;

  /// Tooltip for the button that takes to the favorites screen
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTooltip;

  /// Message shown when there is an error loading the database
  ///
  /// In en, this message translates to:
  /// **'Error loading database'**
  String get dbError;

  /// AppBar title on the favorites screen
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitleAppBar;

  /// Message shown when there is an error loading favorites
  ///
  /// In en, this message translates to:
  /// **'Erro: {error}'**
  String favoritesErrorLoading(String error);

  /// Message shown when there are no favorite Digimons
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get favoritesNoData;

  /// Message shown when there is an error loading Digimon details
  ///
  /// In en, this message translates to:
  /// **'Error loading details\n{error}'**
  String detailsErrorLoading(String error);

  /// Message shown when a Digimon is added to favorites
  ///
  /// In en, this message translates to:
  /// **'Added to favorites!'**
  String get detailsAddFavorite;

  /// Message shown when a Digimon is removed from favorites
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites!'**
  String get detailsRemoveFavorite;

  /// Section title for status with Digimon level
  ///
  /// In en, this message translates to:
  /// **'Status - Level {level}'**
  String detailsStatusLevelTitle(String level);

  /// Button to show Digimon status at level 1
  ///
  /// In en, this message translates to:
  /// **'Show Lv. 1'**
  String get detailsButtonLevel1;

  /// Button to show Digimon status at level 99
  ///
  /// In en, this message translates to:
  /// **'Show Lv. 99'**
  String get detailsButtonLevel99;

  /// Title for attribute column in status table
  ///
  /// In en, this message translates to:
  /// **'Attribute'**
  String get detailsTitleColumn1;

  /// Title for value column in status table
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get detailsTitleColumn2;

  /// Abbreviation for Hit Points (HP)
  ///
  /// In en, this message translates to:
  /// **'HP'**
  String get detailsStatusHP;

  /// Abbreviation for Skill Points (SP)
  ///
  /// In en, this message translates to:
  /// **'SP'**
  String get detailsStatusSP;

  /// Abbreviation for Attack (ATK)
  ///
  /// In en, this message translates to:
  /// **'ATK'**
  String get detailsStatusATK;

  /// Abbreviation for Defense (DEF)
  ///
  /// In en, this message translates to:
  /// **'DEF'**
  String get detailsStatusDEF;

  /// Abbreviation for Intelligence (INT)
  ///
  /// In en, this message translates to:
  /// **'INT'**
  String get detailsStatusINT;

  /// Abbreviation for Spirit (SPI)
  ///
  /// In en, this message translates to:
  /// **'SPI'**
  String get detailsStatusSPI;

  /// Abbreviation for Speed (SPD)
  ///
  /// In en, this message translates to:
  /// **'SPD'**
  String get detailsStatusSPD;

  /// Section title for resistant attributes
  ///
  /// In en, this message translates to:
  /// **'Resistant Attributes:'**
  String get detailsTitleAtribute;

  /// Section title for resistant elements
  ///
  /// In en, this message translates to:
  /// **'Resistant Elements:'**
  String get detailsTitleElements;

  /// Section title for evolutions
  ///
  /// In en, this message translates to:
  /// **'Evolutions:'**
  String get detailsTitleEvolutions;

  /// Section title for evolution requirements
  ///
  /// In en, this message translates to:
  /// **'Evolution Requirements:'**
  String get detailsTitleEvolutionRequirements;

  /// Button to show less text
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get detailsShowLess;

  /// Button to show more text
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get detailsShowMore;

  /// Text to indicate the source of information, followed by the URL
  ///
  /// In en, this message translates to:
  /// **'Source: {url}'**
  String detailsSource(String url);

  /// Section title for de-digivolutions
  ///
  /// In en, this message translates to:
  /// **'De-digivolutions:'**
  String get detailsTitleDeDigivolutions;

  /// Section title for basic information
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get detailsTitleBasicInfo;

  /// Text to indicate Digimon attribute
  ///
  /// In en, this message translates to:
  /// **'Attribute:'**
  String get detailsAtribute;

  /// Text to indicate Digimon generation
  ///
  /// In en, this message translates to:
  /// **'Generation:'**
  String get detailsGeneration;

  /// Text to indicate Digimon type
  ///
  /// In en, this message translates to:
  /// **'Type:'**
  String get detailsType;

  /// Text to indicate Digimon personality
  ///
  /// In en, this message translates to:
  /// **'Personality:'**
  String get detailsPersonality;

  /// Text for Data type Digimon
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get detailsData;

  /// Text for Vaccine type Digimon
  ///
  /// In en, this message translates to:
  /// **'Vaccine'**
  String get detailsVaccine;

  /// Text for Virus type Digimon
  ///
  /// In en, this message translates to:
  /// **'Virus'**
  String get detailsVirus;

  /// Text for Dark attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get detailsDark;

  /// Text for Earth attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Earth'**
  String get detailsEarth;

  /// Text for Electric attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get detailsElec;

  /// Text for Fire attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get detailsFire;

  /// Text for Ice attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Ice'**
  String get detailsIce;

  /// Text for Light attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get detailsLight;

  /// Text for Null attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Null'**
  String get detailsNull;

  /// Text for Plant attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get detailsPlant;

  /// Text for Steel attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Steel'**
  String get detailsSteel;

  /// Text for Water attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get detailsWater;

  /// Text for Wind attribute Digimon
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get detailsWind;

  /// Text to indicate Digimon attribute Vaccine
  ///
  /// In en, this message translates to:
  /// **'Vaccine'**
  String get detailsAttributeVaccine;

  /// Text to indicate Digimon attribute Data
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get detailsAttributeData;

  /// Text to indicate Digimon attribute Virus
  ///
  /// In en, this message translates to:
  /// **'Virus'**
  String get detailsAttributeVirus;

  /// Text to indicate Digimon attribute Free
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get detailsAttributeFree;

  /// Text to indicate Digimon attribute Variable
  ///
  /// In en, this message translates to:
  /// **'Variable'**
  String get detailsAttributeVariable;

  /// Text to indicate Digimon attribute Unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get detailsAttributeUnknown;

  /// Text to indicate Digimon attribute No Data
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get detailsAttributeNoData;

  /// Title for the dialog that explains the symbols used in Digimon details
  ///
  /// In en, this message translates to:
  /// **'Symbol Explanations'**
  String get detailsSymbolHintTitle;

  /// Explanation for the 2x damage symbol
  ///
  /// In en, this message translates to:
  /// **'2x Damage'**
  String get detailsSymbol2xDamage;

  /// Explanation for the 1.5x damage symbol
  ///
  /// In en, this message translates to:
  /// **'1.5x Damage'**
  String get detailsSymbol1HalfDamage;

  /// Explanation for the 0.5x damage symbol
  ///
  /// In en, this message translates to:
  /// **'0.5x Damage'**
  String get detailsSymbolHalfDamage;

  /// Explanation for the no effect symbol
  ///
  /// In en, this message translates to:
  /// **'No Effect'**
  String get detailsSymbolNoEffect;

  /// Explanation for the no damage symbol
  ///
  /// In en, this message translates to:
  /// **'No Damage'**
  String get detailsSymbolNoDamage;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'pt': return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
