import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/error/exceptions.dart';
import '../models/feelings_table.dart';

abstract class GoalUpdateLocalDataSource {
  Stream<List<FeelingRecord>> watchFeelings();

  /// Makes the saved feelings exactly [rows] (one transaction).
  Future<void> replaceFeelings(List<Map<String, dynamic>> rows);
}

@LazySingleton(as: GoalUpdateLocalDataSource)
class GoalUpdateLocalDataSourceImpl implements GoalUpdateLocalDataSource {
  final AppDatabase db;

  GoalUpdateLocalDataSourceImpl(this.db);

  @override
  Stream<List<FeelingRecord>> watchFeelings() =>
      (db.select(db.feelingsTable)..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.id),
          ]))
          .watch();

  @override
  Future<void> replaceFeelings(List<Map<String, dynamic>> rows) async {
    try {
      await db.transaction(() async {
        final companions = rows.map(feelingRowCompanion).toList();
        final ids = [for (final c in companions) c.id.value];
        await (db.delete(
          db.feelingsTable,
        )..where((t) => t.id.isNotIn(ids))).go();
        await db.batch(
          (b) => b.insertAllOnConflictUpdate(db.feelingsTable, companions),
        );
      });
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
