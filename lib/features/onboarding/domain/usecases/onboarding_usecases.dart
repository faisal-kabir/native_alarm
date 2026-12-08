import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/onboarding_answers.dart';
import '../repositories/onboarding_repository.dart';

/// Whether the onboarding is finished on this device (the app opens on it until then).
@lazySingleton
class IsOnboardingDoneUseCase implements UseCase<bool, NoParams> {
  final OnboardingRepository repository;

  IsOnboardingDoneUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) => repository.isDone();
}

/// Finishes the onboarding: the answers are kept on the device (it never shows again)
/// and sent to the server (`false` when that waits for the next open).
@lazySingleton
class FinishOnboardingUseCase implements UseCase<bool, OnboardingAnswers> {
  final OnboardingRepository repository;

  FinishOnboardingUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(OnboardingAnswers answers) =>
      repository.finish(answers.copyWith(completedAt: DateTime.now()));
}

/// Sends finished answers that could not reach the server before (run on every open
/// with a session).
@lazySingleton
class UploadPendingOnboardingUseCase implements UseCase<bool, NoParams> {
  final OnboardingRepository repository;

  UploadPendingOnboardingUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) =>
      repository.uploadPending();
}

/// The system's notification question; `true` when allowed.
@lazySingleton
class RequestNotificationsUseCase implements UseCase<bool, NoParams> {
  final OnboardingRepository repository;

  RequestNotificationsUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) =>
      repository.requestNotifications();
}
