import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/database/database_helper.dart';
import 'package:medikeep/core/notification/notification_service.dart';
import 'package:medikeep/core/routes/go_router.dart';
import 'core/constant/app_color.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //Firebase initialization
  await Firebase.initializeApp();

  //initialize SQL Database
  await DatabaseHelper.instance.database;

  // Notification initialization
  final notification = NotificationService();

  await notification.initialize();
  await notification.configureTimeZone();
  await notification.requestPermission();

  //Lunch Application
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final route = ref.watch(routerProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MediKeep',
      theme: ThemeData(
        // AppBar Theme
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xfffef6ff),
          foregroundColor: AppColor.mainColor,
          surfaceTintColor: Color(0xfffef6ff),
          titleTextStyle: AppTextSize.headingSmall(context),
        ),

        // Elevated Button Theme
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

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: route,
    );
  }
}
