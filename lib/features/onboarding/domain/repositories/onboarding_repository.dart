import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/onboarding_answers.dart';

abstract class OnboardingRepository {
  /// Whether this device has finished the onboarding (it shows only until then).
  Future<Either<Failure, bool>> isDone();

  /// Keeps [answers] on the device as finished, then sends them to the server. The
  /// device part must succeed; a failed upload is a [Right] too (sent later, see
  /// [uploadPending]) and says so with `false`.
  Future<Either<Failure, bool>> finish(OnboardingAnswers answers);

  /// Sends finished answers the server does not have yet; `true` when nothing is left.
  Future<Either<Failure, bool>> uploadPending();

  /// Asks the system to allow notifications; `true` when allowed.
  Future<Either<Failure, bool>> requestNotifications();
}
