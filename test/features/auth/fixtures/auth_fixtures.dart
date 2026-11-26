import 'package:heavens_architecture/features/auth/presentation/models/account_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/business_option_view_data.dart';

const ownerAccount = AccountViewData(
  fullName: 'Heaven Architecture Owner',
  email: 'owner@heavenarchitecture.local',
  roleLabel: 'Owner',
  businessName: 'Heaven Architecture',
  hasOtherBusinesses: true,
);

const singleBusinessAccount = AccountViewData(
  fullName: 'Site Supervisor',
  email: 'supervisor@heavenarchitecture.local',
  roleLabel: 'Site Supervisor',
  businessName: 'Heaven Architecture',
  hasOtherBusinesses: false,
);

const businessOptions = [
  BusinessOptionViewData(
    id: '22222222-2222-4222-8222-222222222222',
    name: 'Heaven Architecture',
    roleLabel: 'Owner',
    isCurrent: true,
  ),
  BusinessOptionViewData(
    id: '33333333-3333-4333-8333-333333333333',
    name: 'Second Site Works',
    roleLabel: 'Administrator',
    isCurrent: false,
  ),
];

const longMessage =
    'This account has no active business membership, so nothing can be '
    'opened until an owner adds you to a business again.';
