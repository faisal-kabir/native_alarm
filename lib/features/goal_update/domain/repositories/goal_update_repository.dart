import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/feeling.dart';
import '../entities/goal_update.dart';

/// The feelings (server content) and the writes to a goal's journey. The updates
/// themselves are read with the goal: `Reason.updates`.
abstract class GoalUpdateRepository {
  /// The feelings saved on the device, in the server's order; emits on change.
  Stream<Either<Failure, List<Feeling>>> watchFeelings();

  /// Downloads the feelings into the device's copy (kept as is when offline).
  Future<Either<Failure, Unit>> refreshFeelings();

  /// Adds an update at the top of goal [reasonId]'s journey (server first, then the
  /// device).
  Future<Either<Failure, GoalUpdate>> addUpdate(
    int reasonId,
    GoalUpdateDraft draft,
  );

  /// Changes update [id]'s words and feeling.
  Future<Either<Failure, GoalUpdate>> editUpdate(
    int reasonId,
    String id,
    GoalUpdateDraft draft,
  );

  /// Removes update [id] from the goal's journey.
  Future<Either<Failure, Unit>> deleteUpdate(int reasonId, String id);
}
