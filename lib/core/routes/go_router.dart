import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:medikeep/core/routes/main_navigation.dart';
import 'package:medikeep/features/onboarding/presentation/screens/onboarding_screen.dart';

import 'package:medikeep/features/alert/presentation/screens/alert_screen.dart';
import 'package:medikeep/features/auth/presentation/screens/auth_screen.dart';
import 'package:medikeep/features/community/data/models/bloodPost_model.dart';
import 'package:medikeep/features/community/presentation/screens/bloodPostDetail_screen.dart';
import 'package:medikeep/features/community/presentation/screens/communityPost_screen.dart';
import 'package:medikeep/features/community/presentation/screens/community_screen.dart';
import 'package:medikeep/features/drug_safety/data/models/medicine_info_model.dart';
import 'package:medikeep/features/drug_safety/presentation/screens/drug_detail_screen.dart';
import 'package:medikeep/features/drug_safety/presentation/screens/drug_safety_screen.dart';
import 'package:medikeep/features/home/presentation/screens/home_screen.dart';
import 'package:medikeep/features/medicine/data/models/medicine_model.dart';
import 'package:medikeep/features/medicine/presentation/screens/addMedicine_screen.dart';
import 'package:medikeep/features/medicine/presentation/screens/medicineDetail_screen.dart';
import 'package:medikeep/features/medicine/presentation/screens/medicine_screen.dart';
import 'package:medikeep/features/setting/presentation/screens/about_screen.dart';
import 'package:medikeep/features/setting/presentation/screens/setting_screen.dart';

final routerProvider = Provider.family<GoRouter, bool>((
  ref,
  onboardingCompleted,
) {
  return GoRouter(
    initialLocation: onboardingCompleted ? '/home' : '/onboarding',

    routes: [
      // Onboarding
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      GoRoute(
        path: '/addMedicine',
        builder: (context, state) {
          final medicine = state.extra as MedicineModel?;
          return AddMedicineScreen(medicine: medicine);
        },
      ),

      GoRoute(
        path: '/postScreen',
        builder: (context, state) => CommunityPostScreen(),
      ),

      GoRoute(
        path: '/settingScreen',
        builder: (context, state) => SettingScreen(),
      ),

      GoRoute(
        path: '/drugScreen',
        builder: (context, state) => DrugSafetyScreen(),
      ),

      GoRoute(
        path: '/medicineDetail',
        builder: (context, state) {
          final task = state.extra as MedicineModel;
          return MedicineDetailScreen(medicineModel: task);
        },
      ),

      GoRoute(
        path: '/drugDetails',
        builder: (context, state) {
          final medicine = state.extra as MedicineInfoModel;
          return DrugDetailsScreen(medicine: medicine);
        },
      ),

      GoRoute(
        path: '/bloodDetail',
        builder: (context, state) {
          final bloodModel = state.extra as BloodPostModel;
          return BloodPostDetailScreen(bloodPostModel: bloodModel);
        },
      ),

      GoRoute(path: '/authScreen', builder: (context, state) => AuthScreen()),

      GoRoute(path: '/about', builder: (context, state) => AboutScreen()),

      // Main Navigation
      ShellRoute(
        builder: (context, state, child) {
          return MainNavigation(child: child);
        },
        routes: [
          GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
          GoRoute(
            path: '/medicineScreen',
            builder: (context, state) => MedicineScreen(),
          ),
          GoRoute(path: '/alert', builder: (context, state) => AlertScreen()),
          GoRoute(
            path: '/community',
            builder: (context, state) => CommunityScreen(),
          ),
        ],
      ),
    ],
  );
});
