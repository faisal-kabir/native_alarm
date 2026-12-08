import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../alarm/domain/entities/alarm.dart';
import '../../../alarm/domain/usecases/watch_alarms_usecase.dart';
import '../../../reasons/domain/usecases/rename_reason_usecase.dart';
import 'reason_ready_event.dart';
import 'reason_ready_state.dart';

/// The "Your reason is ready." screen: holds the reason's name and saves renames
/// (the row of `reason` is updated by its id; the device copy follows), and picks
/// the buttons: back to the alarm, or by the free alarm places.
@injectable
class ReasonReadyBloc extends Bloc<ReasonReadyEvent, ReasonReadyState> {
  final RenameReasonUseCase renameReasonUseCase;
  final WatchAlarmsUseCase watchAlarmsUseCase;

  ReasonReadyBloc(this.renameReasonUseCase, this.watchAlarmsUseCase)
    : super(const ReasonReadyState()) {
    on<ReasonReadyStartedEvent>(_onStarted);
    on<ReasonRenamedEvent>(_onRenamed);
  }

  Future<void> _onStarted(
    ReasonReadyStartedEvent event,
    Emitter<ReasonReadyState> emit,
  ) async {
    emit(
      ReasonReadyState(
        id: event.id,
        name: event.name,
        foot: event.forAlarm
            ? ReasonReadyFoot.returnToAlarm
            : ReasonReadyFoot.useOrLater,
      ),
    );
    if (event.forAlarm) return;
    await emit.forEach<Either<Failure, List<Alarm>>>(
      watchAlarmsUseCase(NoParams()),
      onData: (result) => result.fold(
        (_) => state,
        (alarms) => state.copyWith(
          foot: alarms.length < AppConstant.maxAlarmCount
              ? ReasonReadyFoot.useOrLater
              : ReasonReadyFoot.done,
        ),
      ),
    );
  }

  /// Shows the new name at once; puts the old one back if the server says no.
  Future<void> _onRenamed(
    ReasonRenamedEvent event,
    Emitter<ReasonReadyState> emit,
  ) async {
    final name = event.name.trim();
    final previous = state.name;
    if (name.isEmpty || name == previous) return;
    emit(state.copyWith(name: name));
    final result = await renameReasonUseCase(
      RenameReasonParams(state.id, name),
    );
    result.fold(
      (_) => emit(
        state.copyWith(
          name: previous,
          renameFailures: state.renameFailures + 1,
        ),
      ),
      (_) {},
    );
  }
}
