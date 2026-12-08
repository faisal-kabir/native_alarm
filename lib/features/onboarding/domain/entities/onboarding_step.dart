/// The onboarding's screens. Each is its own route (`/onboarding/<name>`, see
/// [path]), so moving on is a push with the app's page transition and back is a pop
/// (the button or the system gesture).
enum OnboardingStep {
  hook,
  signIn,
  mirror,
  snooze,
  year,
  normal,
  whyNotWhen,
  firstName,
  topic,
  purpose,
  matter,
  voice,
  soundtrack,
  when,
  writing,
  hear,
  alarm,
  notify,
  paywall,
  offer,
  done;

  /// The route of this screen.
  String get path => '/onboarding/$name';

  /// The step a route's `:step` names; the first for an unknown one.
  static OnboardingStep fromName(String? name) =>
      values.firstWhere((s) => s.name == name, orElse: () => hook);

  /// The main path, in order (sign in and the exit offer are side screens).
  static const List<OnboardingStep> order = [
    hook,
    mirror,
    snooze,
    year,
    normal,
    whyNotWhen,
    firstName,
    topic,
    purpose,
    matter,
    voice,
    soundtrack,
    when,
    writing,
    hear,
    alarm,
    notify,
    paywall,
    done,
  ];

  /// The screen after this one on the main path (the last one has none).
  OnboardingStep? get next {
    final i = order.indexOf(this);
    return i < 0 || i == order.length - 1 ? null : order[i + 1];
  }
}
