
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/database/database_helper.dart';
import 'package:medikeep/core/notification/notification_service.dart';
import 'package:medikeep/core/routes/go_router.dart';

import 'core/constant/app_color.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase initialization
  await Firebase.initializeApp();

  // Initialize SQL Database
  await DatabaseHelper.instance.database;

  // Notification initialization
  final notification = NotificationService();

  await notification.initialize();
  await notification.configureTimeZone();
  await notification.requestPermission();

  // Check onboarding status
  final prefs = await SharedPreferences.getInstance();
  final onboardingCompleted =
      prefs.getBool('onboarding_completed') ?? false;

  // Launch Application
  runApp(
    ProviderScope(
      child: MyApp(
        onboardingCompleted: onboardingCompleted,
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({
    super.key,
    required this.onboardingCompleted,
  });

  final bool onboardingCompleted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final route = ref.watch(routerProvider(onboardingCompleted));

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MediKeep',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xfffef6ff),
          foregroundColor: AppColor.mainColor,
          surfaceTintColor: const Color(0xfffef6ff),
          titleTextStyle: AppTextSize.headingSmall(context),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 45),
            textStyle: AppTextSize.buttonTextLarge(context),
            foregroundColor: Colors.white,
            backgroundColor: AppColor.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      routerConfig: route,
    );
  }
}
