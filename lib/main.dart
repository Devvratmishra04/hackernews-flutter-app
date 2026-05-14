import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import 'providers/stories_provider.dart';
import 'providers/comments_provider.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'models/story.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StoriesProvider()),
        ChangeNotifierProvider(create: (_) => CommentsProvider()),
      ],
      child: const HackerNewsApp(),
    ),
  );
}

class HackerNewsApp extends StatelessWidget {
  const HackerNewsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (BuildContext context, GoRouterState state) {
            return const HomeScreen();
          },
          routes: <RouteBase>[
            GoRoute(
              path: 'story/:id',
              builder: (BuildContext context, GoRouterState state) {
                final story = state.extra as Story;
                return DetailScreen(story: story);
              },
            ),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Hacker News Clone',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF6600),
        scaffoldBackgroundColor: const Color(0xFFF6F6EF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF6600),
          foregroundColor: Colors.black,
        ),
        fontFamily: 'Verdana',
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFFFF6600),
        ),
      ),
      routerConfig: router,
    );
  }
}
