abstract class RouteNames {
  static const dashboard = 'dashboard';
  static const dashboardPath = '/dashboard';
  static const createReason = 'createReason';
  static const createReasonPath = '/createReason';
  static const reasonReady = 'reasonReady';
  static const reasonReadyPath = '/reasonReady';
  static const reasonDetail = 'reasonDetail';
  static const reasonDetailPath = '/reasonDetail';
  static const journey = 'journey';
  static const journeyPath = '/journey';
  static const createAlarm = 'createAlarm';
  static const createAlarmPath = '/createAlarm';
  static const profile = 'profile';
  static const profilePath = '/profile';
  static const editAlarm = 'editAlarm';
  static const editAlarmPath = '/editAlarm';
  static const onboarding = 'onboarding';

  /// One onboarding screen: `/onboarding/<step name>` (`OnboardingStep.path`).
  static const onboardingPath = '/onboarding/:step';
}
