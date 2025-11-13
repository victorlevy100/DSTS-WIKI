import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/details/widgets/details_screen.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/favorite/widgets/favorite_screen.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/search/widgets/search_screen.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/evolution_plan/widgets/evolution_plan_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) =>
          const MaterialPage(child: SearchScreen()),
    ),
    GoRoute(
      path: '/evolution-plan/:id',
      pageBuilder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return CustomTransitionPage(
          key: state.pageKey,
          child: EvolutionPlanScreen(digimonId: id),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      path: '/details/:id',
      pageBuilder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return CustomTransitionPage(
          key: state.pageKey,
          child: DigimonDetailsScreen(digimonId: id),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    ),
    GoRoute(
      path: '/favorites',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const FavoriteScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),
  ],
);
