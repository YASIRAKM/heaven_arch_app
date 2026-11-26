import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// Input for [ReconcileCashEntries].
@immutable
final class ReconcileCashEntriesParams {
  const ReconcileCashEntriesParams({
    required this.entryIds,
    required this.reconciled,
  });

  final List<String> entryIds;
  final bool reconciled;

  @override
  bool operator ==(Object other) =>
      other is ReconcileCashEntriesParams &&
      other.reconciled == reconciled &&
      _sameIds(other.entryIds, entryIds);

  @override
  int get hashCode => Object.hash(Object.hashAll(entryIds), reconciled);

  static bool _sameIds(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// `POST /cashbook/reconcile` (Owner, Admin; not idempotent): marks entries
/// reconciled or unreconciled. Returns the server's updated count.
final class ReconcileCashEntries
    implements UseCase<int, ReconcileCashEntriesParams> {
  const ReconcileCashEntries(this._repository);

  final CashbookRepository _repository;

  @override
  FutureEither<int> call(ReconcileCashEntriesParams params) async {
    final invalid = CashbookRules.reconcile(params.entryIds);
    if (invalid != null) return Left(invalid);
    return _repository.reconcile(
      entryIds: params.entryIds,
      reconciled: params.reconciled,
    );
  }
}
