import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/goal_update_repository.dart';

/// Brings the device's feelings up to date with the server.
@lazySingleton
class RefreshFeelingsUseCase implements UseCase<Unit, NoParams> {
  final GoalUpdateRepository repository;

  RefreshFeelingsUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) =>
      repository.refreshFeelings();
}
