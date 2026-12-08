import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/route_names.dart';
import '../../../../main.dart';
import '../../../create_reason/presentation/bloc/create_reason_bloc.dart';
import '../../../create_reason/presentation/bloc/create_reason_event.dart';
import '../../../settings/presentation/bloc/account_bloc.dart';
import '../../../splash/presentation/widgets/eala_splash.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../../../../core/theme/app_theme.dart';

/// Holds the onboarding's BLoCs above all its screens (each screen is a route inside
/// this shell): [OnboardingBloc] (its own answers and the work at the end), the
/// Create Goal steps' [CreateReasonBloc] (the first goal; its screens are reused as
/// they are) and the shared [AccountBloc] (Apple / Google sign-in). When the
/// onboarding is finished it opens the app.
class OnboardingShell extends StatelessWidget {
  const OnboardingShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (_) =>
              instance<OnboardingBloc>()..add(const OnboardingStartedEvent()),
        ),
        BlocProvider(
          lazy: false,
          create: (_) => instance<CreateReasonBloc>()
            ..add(const LoadTopicsEvent())
            ..add(const LoadVoicesEvent())
            ..add(const LoadSoundTypesEvent()),
        ),
        BlocProvider.value(value: instance<AccountBloc>()),
      ],
      child: BlocListener<OnboardingBloc, OnboardingState>(
        listenWhen: (a, b) => a.finishWork != b.finishWork,
        listener: (context, state) {
          switch (state.finishWork) {
            case OnboardingWork.done:
              // Straight into the app: the splash belongs to a cold start.
              SplashGate.skipThisRun();
              context.go(RouteNames.dashboardPath);
            case OnboardingWork.failed:
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(appLanguage(context).onboarding_finish_failed),
                ),
              );
            case OnboardingWork.idle || OnboardingWork.working:
              break;
          }
        },
        // The onboarding is set in Inter: every text role, shared widgets too.
        child: Theme(
          data: appTheme(
            context,
          ).copyWith(textTheme: InterText.theme(appTheme(context).textTheme)),
          // A Scaffold so the snackbars (sign-in, alarm, finish) have
          // somewhere to show; the screens keep the keyboard themselves.
          child: Scaffold(
            backgroundColor: Colors.transparent,
            resizeToAvoidBottomInset: false,
            body: child,
          ),
        ),
      ),
    );
  }
}
