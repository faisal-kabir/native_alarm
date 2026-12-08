import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/goal_update.dart';
import '../repositories/goal_update_repository.dart';

class EditGoalUpdateParams extends Equatable {
  final int reasonId;
  final String id;
  final GoalUpdateDraft draft;

  const EditGoalUpdateParams(this.reasonId, this.id, this.draft);

  @override
  List<Object?> get props => [reasonId, id, draft];
}

/// Changes the words or feeling of an update.
@lazySingleton
class EditGoalUpdateUseCase
    implements UseCase<GoalUpdate, EditGoalUpdateParams> {
  final GoalUpdateRepository repository;

  EditGoalUpdateUseCase(this.repository);

  @override
  Future<Either<Failure, GoalUpdate>> call(EditGoalUpdateParams params) =>
      repository.editUpdate(params.reasonId, params.id, params.draft);
}
