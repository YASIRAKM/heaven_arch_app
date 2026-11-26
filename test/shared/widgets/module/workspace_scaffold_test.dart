import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/module/workspace_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../../helpers/layout_matrix.dart';
import '../../../helpers/pump_app.dart';

enum _Tab { overview, bills, ledger }

final class _Calls {
  _Tab? tab;
  final actions = <String>[];
  bool clientOpened = false;
}

Widget _workspace(_Calls calls, {_Tab selected = _Tab.overview}) => Scaffold(
  body: WorkspaceScaffold(
    eyebrow: 'Project workspace · Northstar Homes',
    title: 'Greenfield Residence',
    meta: [
      WorkspaceMetaItem(
        text: 'Northstar Homes',
        onTap: () => calls.clientOpened = true,
      ),
      const WorkspaceMetaItem(text: 'New Building'),
      const WorkspaceMetaItem(text: 'Whitefield, Bengaluru'),
    ],
    status: const StatusBadge(label: 'Active', tone: StatusTone.success),
    subtitle: 'Project workspace · 3,240 sq ft',
    actions: [
      ModuleAction(
        label: 'Add bill',
        emphasis: ModuleActionEmphasis.primary,
        onPressed: () => calls.actions.add('Add bill'),
      ),
    ],
    moreActions: [
      ModuleAction(
        label: 'Add project credit',
        onPressed: () => calls.actions.add('Add project credit'),
      ),
    ],
    quickActions: [
      ModuleAction(
        label: 'Add quotation',
        onPressed: () => calls.actions.add('Add quotation'),
      ),
      const ModuleAction(
        label: 'Add settlement',
        onPressed: null,
        disabledReason: 'Project is closed',
      ),
    ],
    tabs: ModuleOptionSet<_Tab>(
      options: const [
        ModuleOption(value: _Tab.overview, label: 'Overview'),
        ModuleOption(value: _Tab.bills, label: 'Bills', count: 2),
        ModuleOption(value: _Tab.ledger, label: 'Ledger'),
      ],
      selected: selected,
      onChanged: (tab) => calls.tab = tab,
    ),
    body: ModuleSectionList(
      children: [
        for (var i = 0; i < 6; i++)
          SurfaceCard(
            title: 'Section $i',
            footnote: 'Ledger totals reflect approved source records.',
            child: const SizedBox(height: 120),
          ),
      ],
    ),
  ),
);

Future<void> _setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testLayoutMatrix('WorkspaceScaffold', () => _workspace(_Calls()));

  for (final (width, label) in [(400.0, 'compact'), (1280.0, 'expanded')]) {
    group('at $label width', () {
      testWidgets('shows context, tabs with counts and the body', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_workspace(_Calls()));
        expect(find.text('Greenfield Residence'), findsOneWidget);
        expect(find.text('Whitefield, Bengaluru'), findsOneWidget);
        expect(find.text('2'), findsOneWidget);
        expect(find.text('Section 0'), findsOneWidget);
      });

      testWidgets('marks the route tab as selected', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_workspace(_Calls(), selected: _Tab.ledger));
        expect(
          tester.getSemantics(find.text('Ledger')),
          containsSemantics(isSelected: true, isButton: true),
        );
      });

      testWidgets('tabs, actions and the client link call back', (
        tester,
      ) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_workspace(calls));
        await tester.tap(find.text('Bills'));
        await tester.tap(find.text('Add bill'));
        await tester.tap(find.text('Add quotation'));
        await tester.tap(find.text('Northstar Homes'));
        expect(calls.tab, _Tab.bills);
        expect(calls.actions, ['Add bill', 'Add quotation']);
        expect(calls.clientOpened, isTrue);
      });

      testWidgets('more actions opens a menu', (tester) async {
        await _setWidth(tester, width);
        final calls = _Calls();
        await tester.pumpApp(_workspace(calls));
        await tester.tap(find.text('More actions'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Add project credit'));
        await tester.pumpAndSettle();
        expect(calls.actions, ['Add project credit']);
      });
    });
  }

  testWidgets('a disabled quick action explains why', (tester) async {
    await _setWidth(tester, 1280);
    await tester.pumpApp(_workspace(_Calls()));
    expect(find.byTooltip('Project is closed'), findsOneWidget);
  });
}
