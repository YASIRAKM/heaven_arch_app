import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/di/feature_bindings.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';

import '../../features/materials/materials_mocks.dart';
import '../../features/projects/helpers/projects_mocks.dart';

void main() {
  test('each cross-feature port resolves to the owning feature', () {
    final projects = MockProjectsRepository();
    final bills = MockMaterialBillRepository();
    final c = ProviderContainer.test(
      overrides: [
        ...featureBindings,
        projectsRepositoryProvider.overrideWithValue(projects),
        materialBillRepositoryProvider.overrideWithValue(bills),
      ],
    );

    expect(c.read(clientsProjectsRepositoryProvider), same(projects));
    expect(c.read(settlementProjectsRepositoryProvider), same(projects));
    expect(c.read(billsMaterialBillRepositoryProvider), same(bills));
    expect(c.read(workspaceActionLauncherProvider), isNotNull);
  });

  test('an unbound port fails loudly instead of guessing', () {
    final c = ProviderContainer.test();

    expect(
      () => c.read(clientsProjectsRepositoryProvider),
      throwsA(anything),
    );
  });
}
