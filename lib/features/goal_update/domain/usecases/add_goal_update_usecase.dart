import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/goal_update.dart';
import '../repositories/goal_update_repository.dart';

class AddGoalUpdateParams extends Equatable {
  final int reasonId;
  final GoalUpdateDraft draft;

  const AddGoalUpdateParams(this.reasonId, this.draft);

  @override
  List<Object?> get props => [reasonId, draft];
}

/// Adds an update to a goal's journey.
@lazySingleton
class AddGoalUpdateUseCase implements UseCase<GoalUpdate, AddGoalUpdateParams> {
  final GoalUpdateRepository repository;

  AddGoalUpdateUseCase(this.repository);

  @override
  Future<Either<Failure, GoalUpdate>> call(AddGoalUpdateParams params) =>
      repository.addUpdate(params.reasonId, params.draft);
}
