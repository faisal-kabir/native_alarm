import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/onboarding_answers.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_data_sources.dart';

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource local;
  final OnboardingRemoteDataSource remote;
  final NotificationPermissionDataSource notifications;

  OnboardingRepositoryImpl(this.local, this.remote, this.notifications);

  @override
  Future<Either<Failure, bool>> isDone() async {
    try {
      return Right(await local.read() != null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> finish(OnboardingAnswers answers) async {
    try {
      // The device first: the onboarding must never show again, online or not.
      await local.save(answers, uploaded: false);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
    return Right(await _send(answers));
  }

  @override
  Future<Either<Failure, bool>> uploadPending() async {
    try {
      final saved = await local.read();
      if (saved == null || saved.uploaded) return const Right(true);
      return Right(await _send(saved.answers));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  /// Sends [answers]; on success the device's copy is marked as sent.
  Future<bool> _send(OnboardingAnswers answers) async {
    try {
      await remote.upload(answers);
      await local.save(answers, uploaded: true);
      return true;
    } catch (e) {
      debugPrint('Onboarding answers not sent yet: $e');
      return false;
    }
  }

  @override
  Future<Either<Failure, bool>> requestNotifications() async {
    try {
      return Right(await notifications.request());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
