import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/supabase/own_user_id.dart';
import '../../domain/entities/onboarding_answers.dart';
import '../models/onboarding_answers_model.dart';

/// The device's record of a finished onboarding.
abstract class OnboardingLocalDataSource {
  /// The finished answers and whether the server has them; null before it is finished.
  Future<({OnboardingAnswers answers, bool uploaded})?> read();
  Future<void> save(OnboardingAnswers answers, {required bool uploaded});
}

@LazySingleton(as: OnboardingLocalDataSource)
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final AppDatabase db;

  OnboardingLocalDataSourceImpl(this.db);

  @override
  Future<({OnboardingAnswers answers, bool uploaded})?> read() async {
    try {
      final row = await db.select(db.onboardingTable).getSingleOrNull();
      if (row == null) return null;
      return (
        answers: onboardingAnswersFromText(row.answers),
        uploaded: row.uploaded,
      );
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> save(OnboardingAnswers answers, {required bool uploaded}) async {
    try {
      await db
          .into(db.onboardingTable)
          .insertOnConflictUpdate(
            OnboardingTableCompanion(
              id: const Value(1),
              answers: Value(jsonEncode(onboardingAnswersToJson(answers))),
              uploaded: Value(uploaded),
            ),
          );
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}

/// The server's `onboarding` table (one row per user, written again on retry).
abstract class OnboardingRemoteDataSource {
  Future<void> upload(OnboardingAnswers answers);
}

@LazySingleton(as: OnboardingRemoteDataSource)
class OnboardingRemoteDataSourceImpl implements OnboardingRemoteDataSource {
  final SupabaseClient client;
  final OwnUserId ownUserId;

  OnboardingRemoteDataSourceImpl(this.client, this.ownUserId);

  @override
  Future<void> upload(OnboardingAnswers answers) async {
    final userId = await ownUserId();
    try {
      await client
          .from('onboarding')
          .upsert(onboardingRow(userId, answers), onConflict: 'user_id');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

/// The system's notification question.
abstract class NotificationPermissionDataSource {
  Future<bool> request();
}

@LazySingleton(as: NotificationPermissionDataSource)
class NotificationPermissionDataSourceImpl
    implements NotificationPermissionDataSource {
  final NotificationService service;

  NotificationPermissionDataSourceImpl(this.service);

  @override
  Future<bool> request() => service.requestPermission();
}
