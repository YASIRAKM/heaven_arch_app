import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workspace_action_launcher.g.dart';

/// Launches project creation workflows directly inside Project Workspace
/// without switching to another destination (`F15` composition root).
abstract interface class WorkspaceActionLauncher {
  Future<void> addQuotation(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  });

  Future<void> addCredit(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  });

  Future<void> addBill(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  });

  Future<void> addSiteExpense(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  });

  Future<void> addSettlement(
    BuildContext context,
    WidgetRef ref, {
    required ProjectDetail detail,
    required VoidCallback onSaved,
  });
}

/// Bound in `lib/app/di/feature_bindings.dart`.
@riverpod
WorkspaceActionLauncher? workspaceActionLauncher(Ref ref) => null;
