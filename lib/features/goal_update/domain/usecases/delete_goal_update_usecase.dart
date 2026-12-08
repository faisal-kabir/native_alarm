import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/goal_update_repository.dart';

class DeleteGoalUpdateParams extends Equatable {
  final int reasonId;
  final String id;

  const DeleteGoalUpdateParams(this.reasonId, this.id);

  @override
  List<Object?> get props => [reasonId, id];
}

/// Deletes an update from a goal's journey.
@lazySingleton
class DeleteGoalUpdateUseCase
    implements UseCase<Unit, DeleteGoalUpdateParams> {
  final GoalUpdateRepository repository;

  DeleteGoalUpdateUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(DeleteGoalUpdateParams params) =>
      repository.deleteUpdate(params.reasonId, params.id);
}
