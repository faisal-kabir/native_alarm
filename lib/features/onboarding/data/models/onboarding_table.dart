import 'package:drift/drift.dart';

/// SQL table `onboarding`: one row (id 1) once the onboarding is finished on this
/// device, with every answer (JSON, `onboardingAnswersToJson`) and whether the server
/// has them yet. No row = not finished (a fresh install opens on the onboarding).
@DataClassName('OnboardingRecord')
class OnboardingTable extends Table {
  @override
  String get tableName => 'onboarding';

  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get answers => text().withDefault(const Constant('{}'))();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
