import 'dart:async';
import 'dart:io';

import 'package:eala/core/constants/app_constant.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/di/injection.dart';
import 'core/usecase/usecase.dart';
import 'features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'core/firebase/firebase_initializer.dart';
import 'core/notification/fcm_background_handler.dart';
import 'core/notification/notification_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey();

BuildContext get appContext => navigatorKey.currentContext!;
AppLocalizations appLanguage([BuildContext? context]) =>
    AppLocalizations.of(context ?? appContext)!;

ThemeData appTheme([BuildContext? context]) => Theme.of(context ?? appContext);

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      // ..maxConnectionsPerHost = 2
      ..badCertificateCallback = (
        X509Certificate cert,
        String host,
        int port,
      ) => true;
  }
}

Future<void> main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase first, so Crashlytics catches everything that fails after this point.
  await initializeFirebase();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await configureDependencies();
  await Supabase.initialize(
    url: AppConstant.SUPABASE_URL,
    publishableKey: AppConstant.SUPABASE_KEY,
  );
  await LiquidGlassWidgets.initialize();
  // A fresh install opens on the onboarding (a failed read counts as finished: the
  // app is never locked behind it).
  showOnboarding = !(await instance<IsOnboardingDoneUseCase>()(NoParams()))
      .getOrElse(() => true);
  // Not awaited: the permission prompt and token request must not delay the first
  // frame. During the onboarding its own screen asks for notifications.
  unawaited(
    instance<NotificationService>().initialize(askPermission: !showOnboarding),
  );
  runApp(
    LiquidGlassWidgets.wrap(
      child: const MyApp(),
      brightnessResolver: Theme.maybeBrightnessOf,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 900),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Eala',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: appRouter,
        );
      },
    );
  }
}
