import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../reasons/domain/repositories/reason_repository.dart';
import '../../domain/entities/feeling.dart';
import '../../domain/entities/goal_update.dart';
import '../../domain/repositories/goal_update_repository.dart';
import '../datasources/goal_update_local_data_source.dart';
import '../datasources/goal_update_remote_data_source.dart';
import '../models/feelings_table.dart';

/// Feelings are read from the device's copy (instant, offline too). Updates are part
/// of the goal: every write changes `reason.updates` through [ReasonRepository] (server
/// first, then the device).
@LazySingleton(as: GoalUpdateRepository)
class GoalUpdateRepositoryImpl implements GoalUpdateRepository {
  final GoalUpdateRemoteDataSource remoteDataSource;
  final GoalUpdateLocalDataSource localDataSource;
  final ReasonRepository reasonRepository;

  GoalUpdateRepositoryImpl(
    this.remoteDataSource,
    this.localDataSource,
    this.reasonRepository,
  );

  StreamTransformer<S, Either<Failure, T>> _toEither<S, T>(T Function(S) map) =>
      StreamTransformer.fromHandlers(
        handleData: (data, sink) => sink.add(Right(map(data))),
        handleError: (error, _, sink) =>
            sink.add(Left(CacheFailure(error.toString()))),
      );

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() run) async {
    try {
      return Right(await run());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Stream<Either<Failure, List<Feeling>>> watchFeelings() => localDataSource
      .watchFeelings()
      .transform(_toEither((rows) => [for (final r in rows) r.toEntity()]));

  @override
  Future<Either<Failure, Unit>> refreshFeelings() => _guard(() async {
    final rows = await remoteDataSource.fetchFeelings();
    // An empty answer is never trusted over what is saved.
    if (rows.isNotEmpty) await localDataSource.replaceFeelings(rows);
    return unit;
  });

  @override
  Future<Either<Failure, GoalUpdate>> addUpdate(
    int reasonId,
    GoalUpdateDraft draft,
  ) async {
    final now = DateTime.now();
    final update = GoalUpdate(
      id: 'u_${now.microsecondsSinceEpoch.toRadixString(36)}',
      text: draft.text,
      feelingId: draft.feelingId,
      createdAt: now,
    );
    final result = await reasonRepository.changeUpdates(
      reasonId,
      (saved) => [update, ...saved],
    );
    return result.map((_) => update);
  }

  @override
  Future<Either<Failure, GoalUpdate>> editUpdate(
    int reasonId,
    String id,
    GoalUpdateDraft draft,
  ) async {
    GoalUpdate? edited;
    final result = await reasonRepository.changeUpdates(reasonId, (saved) {
      return [
        for (final u in saved)
          if (u.id == id)
            edited = GoalUpdate(
              id: u.id,
              text: draft.text,
              feelingId: draft.feelingId,
              createdAt: u.createdAt,
            )
          else
            u,
      ];
    });
    final done = edited;
    if (done == null) return const Left(CacheFailure('Update not found'));
    return result.map((_) => done);
  }

  @override
  Future<Either<Failure, Unit>> deleteUpdate(int reasonId, String id) async {
    final result = await reasonRepository.changeUpdates(reasonId, (saved) => [
      for (final u in saved)
        if (u.id != id) u,
    ]);
    return result.map((_) => unit);
  }
}
