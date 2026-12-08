import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../../reasons/domain/usecases/refresh_reasons_usecase.dart';
import '../../../reasons/domain/usecases/watch_reason_usecase.dart';
import '../../domain/entities/feeling.dart';
import '../../domain/entities/goal_update.dart';
import '../../domain/usecases/add_goal_update_usecase.dart';
import '../../domain/usecases/delete_goal_update_usecase.dart';
import '../../domain/usecases/edit_goal_update_usecase.dart';
import '../../domain/usecases/refresh_feelings_usecase.dart';
import '../../domain/usecases/watch_feelings_usecase.dart';
import '../../../../core/usecase/usecase.dart';
import 'goal_updates_event.dart';
import 'goal_updates_state.dart';

/// One goal's journey: its updates (`Reason.updates`, newest first) and the feelings,
/// both read from the device's copy and refreshed behind it; writes go to the server
/// first.
@injectable
class GoalUpdatesBloc extends Bloc<GoalUpdatesEvent, GoalUpdatesState> {
  final WatchReasonUseCase watchReasonUseCase;
  final RefreshReasonsUseCase refreshReasonsUseCase;
  final WatchFeelingsUseCase watchFeelingsUseCase;
  final RefreshFeelingsUseCase refreshFeelingsUseCase;
  final AddGoalUpdateUseCase addUseCase;
  final EditGoalUpdateUseCase editUseCase;
  final DeleteGoalUpdateUseCase deleteUseCase;
  final int reasonId;

  GoalUpdatesBloc(
    this.watchReasonUseCase,
    this.refreshReasonsUseCase,
    this.watchFeelingsUseCase,
    this.refreshFeelingsUseCase,
    this.addUseCase,
    this.editUseCase,
    this.deleteUseCase,
    @factoryParam int? reasonId,
  ) : reasonId = reasonId!,
      super(const GoalUpdatesState()) {
    on<GoalUpdatesStartedEvent>(_onStarted);
    on<GoalUpdateAddedEvent>(
      (e, emit) async => _afterWrite(
        emit,
        await addUseCase(AddGoalUpdateParams(this.reasonId, e.draft)),
      ),
    );
    on<GoalUpdateEditedEvent>(
      (e, emit) async => _afterWrite(
        emit,
        await editUseCase(EditGoalUpdateParams(this.reasonId, e.id, e.draft)),
      ),
    );
    on<GoalUpdateDeletedEvent>((e, emit) async {
      final result = await deleteUseCase(DeleteGoalUpdateParams(this.reasonId, e.id));
      result.fold(
        (_) => emit(state.copyWith(deleteFailures: state.deleteFailures + 1)),
        (_) {},
      );
    });
  }

  void _afterWrite(
    Emitter<GoalUpdatesState> emit,
    Either<Failure, GoalUpdate> result,
  ) {
    result.fold(
      (_) => emit(state.copyWith(saveFailures: state.saveFailures + 1)),
      (_) {},
    );
  }

  Future<void> _onStarted(
    GoalUpdatesStartedEvent event,
    Emitter<GoalUpdatesState> emit,
  ) async {
    // The screens show the device's copy; these only bring it up to date.
    refreshReasonsUseCase(NoParams()).then(
      (r) => r.fold(
        (f) => debugPrint('Goals not refreshed: ${f.message}'),
        (_) {},
      ),
    );
    refreshFeelingsUseCase(NoParams()).then(
      (r) => r.fold(
        (f) => debugPrint('Feelings not refreshed: ${f.message}'),
        (_) {},
      ),
    );
    await Future.wait([
      emit.forEach<Either<Failure, Reason?>>(
        watchReasonUseCase(reasonId),
        onData: (result) => result.fold(
          (_) => state,
          // The goal gone (deleted): the screen leaves, nothing to show.
          (reason) => reason == null
              ? state
              : state.copyWith(updates: reason.updates, loaded: true),
        ),
      ),
      emit.forEach<Either<Failure, List<Feeling>>>(
        watchFeelingsUseCase(),
        onData: (result) => result.fold(
          (_) => state,
          (feelings) => state.copyWith(feelings: feelings),
        ),
      ),
    ]);
  }
}
