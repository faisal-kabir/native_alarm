import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/feeling.dart';
import '../repositories/goal_update_repository.dart';

/// Follows the saved feelings.
@lazySingleton
class WatchFeelingsUseCase {
  final GoalUpdateRepository repository;

  WatchFeelingsUseCase(this.repository);

  Stream<Either<Failure, List<Feeling>>> call() => repository.watchFeelings();
}
