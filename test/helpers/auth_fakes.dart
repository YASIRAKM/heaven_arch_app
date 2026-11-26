import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/domain/entities/business_summary.dart';
import 'package:heavens_architecture/features/auth/domain/entities/membership.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_controller.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';

/// [KeyValueStorage] in memory. Set [failWrites] to make writes throw
/// `CacheException`, as the contract allows.
final class InMemoryKeyValueStorage implements KeyValueStorage {
  final Map<String, String> values = {};
  bool failWrites = false;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    if (failWrites) throw const CacheException('write failed');
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async => values.remove(key);

  @override
  Future<void> clear() async => values.clear();
}

/// A session that starts in [initial] and never restores from the network.
class FakeSessionController extends SessionController {
  FakeSessionController(this.initial);

  final SessionState initial;

  @override
  SessionState build() => initial;
}

const testBusiness = BusinessSummary(
  id: 'b-1',
  name: 'Heaven Architecture',
  currency: 'INR',
  timeZoneId: 'Asia/Kolkata',
);

Account testAccount({
  UserRole role = UserRole.owner,
  List<Membership>? memberships,
}) => Account(
  id: 'u-1',
  fullName: 'Asha Rao',
  email: 'asha@example.com',
  role: role,
  business: testBusiness,
  memberships:
      memberships ??
      [
        Membership(
          businessId: testBusiness.id,
          businessName: testBusiness.name,
          role: role,
          isDefault: true,
        ),
      ],
);
