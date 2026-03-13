import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pdf/features/home/presentation/pages/home_page.dart';
import 'package:smart_pdf/features/pdf_viewer/presentation/pages/pdf_viewer_page.dart';
import 'package:smart_pdf/features/tools/presentation/pages/tools_page.dart';
import 'package:smart_pdf/features/favorites/presentation/pages/favorites_page.dart';
import 'package:smart_pdf/features/settings/presentation/pages/settings_page.dart';
import 'package:smart_pdf/features/navigation/presentation/pages/main_screen.dart';

part 'app_router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/recent',
            builder: (context, state) => const HomePage(), // Placeholder
          ),
          GoRoute(
            path: '/favorites',
            builder: (context, state) => const FavoritesPage(),
          ),
          GoRoute(
            path: '/tools',
            builder: (context, state) => const ToolsPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/pdf_viewer',
        name: 'pdf_viewer',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return PdfViewerPage(
            filePath: extra['filePath'] as String,
            fileName: extra['fileName'] as String,
          );
        },
      ),
    ],
  );
}
