import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/clients/presentation/models/client_profile_actions.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_form_fields.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_status_style.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../fixtures/clients_fixtures.dart';

void main() {
  group('ClientsListArgs', () {
    test('reads view, search and page from the URL', () {
      final args = ClientsListArgs.fromQuery(const {
        'view': 'all',
        'q': ' north ',
        'page': '3',
      });

      expect(args.filter, ClientListFilter.all);
      expect(args.search, 'north');
      expect(args.page, 3);
      expect(args.isFiltered, isTrue);
    });

    test('falls back to defaults for malformed values', () {
      final args = ClientsListArgs.fromQuery(const {
        'view': 'onHold',
        'page': '-2',
      });

      expect(args, const ClientsListArgs());
      expect(args.isFiltered, isFalse);
    });

    test('writes only non-default values back to the URL', () {
      expect(const ClientsListArgs().toQueryParameters(), isEmpty);
      expect(
        const ClientsListArgs(
          filter: ClientListFilter.all,
          search: 'a',
          page: 2,
        ).toQueryParameters(),
        {'view': 'all', 'q': 'a', 'page': '2'},
      );
    });

    test('maps to the API query', () {
      final query = const ClientsListArgs(
        filter: ClientListFilter.all,
        search: 'x',
        page: 2,
      ).toQuery();

      expect(query.includeArchived, isTrue);
      expect(query.page.page, 2);
      expect(query.page.search, 'x');
      expect(const ClientsListArgs().toQuery().page.search, isNull);
    });
  });

  group('ClientProfileActions', () {
    test('an active client is fully manageable by a manager', () {
      final actions = ClientProfileActions.of(sampleClient(), canManage: true);

      expect(actions.canEdit, isTrue);
      expect(actions.canArchive, isTrue);
      expect(actions.canAddProject, isTrue);
    });

    test('an archived client cannot be edited or start projects', () {
      final actions = ClientProfileActions.of(
        sampleClient(isArchived: true),
        canManage: true,
      );

      expect(actions.editBlockedReason, 'Archived clients cannot be edited');
      expect(
        actions.addProjectBlockedReason,
        'Only active clients can start projects',
      );
      expect(actions.canArchive, isFalse);
    });

    test('a read-only role gets the role reason', () {
      final actions = ClientProfileActions.of(sampleClient(), canManage: false);

      expect(actions.editBlockedReason, ClientProfileActions.roleReason);
      expect(actions.canAddProject, isFalse);
    });
  });

  group('ClientFormFields', () {
    test('prefills from a client and maps back to the same input', () {
      final values = ClientFormFields.initialFrom(sampleClient());

      final input = ClientFormFields.toInput(values);

      expect(input.name, 'Northstar Homes');
      expect(input.email, 'aarav@northstarhomes.in');
      expect(input.place, 'Bengaluru');
    });

    test('blank optional values become null', () {
      final values = const RecordFormValues.empty()
          .set(ClientFormFields.name, ' Acme ')
          .set(ClientFormFields.email, '  ');

      final input = ClientFormFields.toInput(values);

      expect(input.name, 'Acme');
      expect(input.email, isNull);
      expect(input.phone, isNull);
    });
  });

  group('status style', () {
    test('client standing maps to label and tone', () {
      expect(ClientStanding.of(sampleClient()).label, 'Active');
      expect(ClientStanding.of(sampleClient()).tone, StatusTone.success);
      expect(
        ClientStanding.of(sampleClient(isArchived: true)).label,
        'Archived',
      );
    });

    test('contact line joins phone and email, or is null', () {
      expect(
        clientContactLine(sampleClient(email: null)),
        '+91 98765 01234',
      );
      expect(clientContactLine(sampleClient(phone: null, email: ' ')), isNull);
    });

    test('owned-project summary uses the Projects category label', () {
      expect(
        ownedProjectSummary(sampleProject()),
        'New building · Whitefield · 3240 sq ft',
      );
    });
  });
}
