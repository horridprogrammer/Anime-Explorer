import 'package:flutter/material.dart';

import 'router.dart';

class AnimeExploreApp extends StatelessWidget {
  const AnimeExploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Anime Explore',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B82F6)),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}

