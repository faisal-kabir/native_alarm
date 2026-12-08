import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/server_value.dart';
import '../../domain/entities/feeling.dart';

/// SQL table `feelings`: the device's copy of the server's `feeling` table, keyed by
/// the server's id. Rows come back as [FeelingRecord].
@DataClassName('FeelingRecord')
class FeelingsTable extends Table {
  @override
  String get tableName => 'feelings';

  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get title => text()();
  TextColumn get meaning => text().nullable()();
  TextColumn get icon => text().nullable()();
  TextColumn get iconFilled => text().nullable()();
  IntColumn get color => integer().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

extension FeelingRecordMapper on FeelingRecord {
  Feeling toEntity() => Feeling(
    id: id,
    name: name,
    title: title,
    meaning: meaning,
    icon: icon,
    iconFilled: iconFilled,
    color: color,
  );
}

/// A server `feeling` row as a row of [FeelingsTable].
FeelingsTableCompanion feelingRowCompanion(Map<String, dynamic> row) {
  final name = (row['name'] as String?) ?? '';
  return FeelingsTableCompanion(
    id: Value((row['id'] as num).toInt()),
    name: Value(name),
    title: Value(cleanText(row['title']) ?? name),
    meaning: Value(cleanText(row['meaning'])),
    icon: Value(cleanText(row['icon'])),
    iconFilled: Value(cleanText(row['icon_filled'])),
    color: Value(parseHexColor(row['color'] as String?)),
    sortOrder: Value((row['sort_order'] as num?)?.toInt() ?? 0),
  );
}
