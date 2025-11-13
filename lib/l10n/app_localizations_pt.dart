// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get searchTitleAppBar => 'Busca';

  @override
  String get modeDarkTooltip => 'Ir para escuro';

  @override
  String get modeLightTooltip => 'Ir para claro';

  @override
  String get searchHint => 'Buscar Digimon';

  @override
  String get noResultsSearch => 'Pesquise por um Digimon acima';

  @override
  String get favoritesTooltip => 'Favoritos';

  @override
  String get dbError => 'Erro ao carregar banco de dados';

  @override
  String get favoritesTitleAppBar => 'Favoritos';

  @override
  String favoritesErrorLoading(String error) {
    return 'Erro: $error';
  }

  @override
  String get favoritesNoData => 'Nenhum favorito ainda';

  @override
  String detailsErrorLoading(String error) {
    return 'Erro ao carregar detalhes\n$error';
  }

  @override
  String get detailsAddFavorite => 'Adicionado aos favoritos!';

  @override
  String get detailsRemoveFavorite => 'Removido dos favoritos!';

  @override
  String detailsStatusLevelTitle(String level) {
    return 'Status - Level $level';
  }

  @override
  String get detailsButtonLevel1 => 'Ver Lv. 1';

  @override
  String get detailsButtonLevel99 => 'Ver Lv. 99';

  @override
  String get detailsTitleColumn1 => 'Atributo';

  @override
  String get detailsTitleColumn2 => 'Valor';

  @override
  String get detailsStatusHP => 'PV';

  @override
  String get detailsStatusSP => 'PH';

  @override
  String get detailsStatusATK => 'ATQ';

  @override
  String get detailsStatusDEF => 'DEF';

  @override
  String get detailsStatusINT => 'INT';

  @override
  String get detailsStatusSPI => 'ESP';

  @override
  String get detailsStatusSPD => 'VEL';

  @override
  String get detailsTitleAtribute => 'Atributos Resistentes:';

  @override
  String get detailsTitleElements => 'Elementos Resistentes:';

  @override
  String get detailsTitleEvolutions => 'Evoluções:';

  @override
  String get detailsTitleEvolutionRequirements => 'Requerimentos de Evolução:';

  @override
  String get detailsShowLess => 'Ver menos';

  @override
  String get detailsShowMore => 'Ver mais';

  @override
  String detailsSource(String url) {
    return 'Fonte: $url';
  }

  @override
  String get detailsTitleDeDigivolutions => 'De-digivoluções:';

  @override
  String get detailsTitleBasicInfo => 'Informações Básicas';

  @override
  String get detailsAtribute => 'Atributo:';

  @override
  String get detailsGeneration => 'Geração:';

  @override
  String get detailsType => 'Tipo:';

  @override
  String get detailsPersonality => 'Personalidade:';

  @override
  String get detailsData => 'Dados';

  @override
  String get detailsVaccine => 'Vacina';

  @override
  String get detailsVirus => 'Vírus';

  @override
  String get detailsDark => 'Escuro';

  @override
  String get detailsEarth => 'Terra';

  @override
  String get detailsElec => 'Elétrico';

  @override
  String get detailsFire => 'Fogo';

  @override
  String get detailsIce => 'Gelo';

  @override
  String get detailsLight => 'Luz';

  @override
  String get detailsNull => 'Neutro';

  @override
  String get detailsPlant => 'Planta';

  @override
  String get detailsSteel => 'Aço';

  @override
  String get detailsWater => 'Água';

  @override
  String get detailsWind => 'Vento';

  @override
  String get detailsAttributeVaccine => 'Vacina';

  @override
  String get detailsAttributeData => 'Dados';

  @override
  String get detailsAttributeVirus => 'Vírus';

  @override
  String get detailsAttributeFree => 'Livre';

  @override
  String get detailsAttributeVariable => 'Variável';

  @override
  String get detailsAttributeUnknown => 'Desconhecido';

  @override
  String get detailsAttributeNoData => 'Sem Dados';

  @override
  String get detailsSymbolHintTitle => 'Explicações dos Símbolos';

  @override
  String get detailsSymbol2xDamage => '2x Dano';

  @override
  String get detailsSymbol1HalfDamage => '1.5x Dano';

  @override
  String get detailsSymbolHalfDamage => '0.5x Dano';

  @override
  String get detailsSymbolNoEffect => 'Sem Efeito';

  @override
  String get detailsSymbolNoDamage => 'Sem Dano';
}
