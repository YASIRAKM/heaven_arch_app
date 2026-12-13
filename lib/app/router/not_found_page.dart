import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Shown for a path no route matches, with a way back.
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({required this.location, super.key});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
          child: EmptyState(
            icon: LucideIcons.searchX,
            title: 'Page not found',
            message: 'Nothing in WorkLedger lives at $location.',
            action: FilledButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go to dashboard'),
            ),
          ),
        ),
      ),
    );
  }
}
