import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/core/notification/notification_service.dart';
import 'package:medikeep/core/utils/app_toast.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';
import 'package:medikeep/shared/widgets/customDialog_widget.dart';

import '../../../auth/presentation/view_model/auth_provider.dart';

class SettingScreen extends ConsumerWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notification = NotificationService();
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            customContainer(
              verticalPadding: 15,
              child: Row(
                spacing: 10,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.pinkAccent.shade100,
                    child: Icon(Icons.person, color: Colors.black, size: 25),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 0,
                    children: [
                      FirebaseAuth.instance.currentUser == null
                          ? Text(
                              'Welcome Boss',
                              style: AppTextSize.headingSmall(context),
                            )
                          : Text(
                              'Guest User',
                              style: AppTextSize.headingSmall(context),
                            ),
                      FirebaseAuth.instance.currentUser == null
                          ? Text(
                              "You're using MediKeep",
                              style: TextStyle(fontSize: 10),
                            )
                          : Text(
                              "You're using MediKeep as a guest",
                              style: TextStyle(fontSize: 10),
                            ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 1),
            customField(
              title: 'Notification',
              subTitle: 'Medicine and expiry notifications',
              icon: Icons.notifications,
              iconColor: Colors.red,
              context: context,
              onTap: () {
                notification.openNotificationSetting();
              },
            ),
            customField(
              title: 'About App',
              subTitle: 'Version, app information and credits',
              icon: Icons.info_outline,
              iconColor: Colors.green,
              context: context,
              onTap: () {
                context.push('/about');
              },
            ),
            customField(
              title: 'Rate MediKeep',
              subTitle: 'Share your feedback on the app',
              icon: Icons.star,
              iconColor: Colors.orangeAccent,
              context: context,
              onTap: () {
                AppToast.showToast('Coming Soon');
              },
            ),
            FirebaseAuth.instance.currentUser == null
                ? Text(''):customField(
              title: 'Logout',
              subTitle: 'Sign out of your account',
              icon: Icons.logout,
              iconColor: Colors.red,
              context: context,
              onTap: () {
                customDialog(
                  onTap: () {
                    ref.read(authProvider.notifier).logout();
                    context.go('/home');
                  },
                  context: context,
                );
              },
            ),
            Expanded(child: SizedBox()),

            const Icon(Icons.favorite, color: Colors.red, size: 22),

            const Text(
              'A HEALTHIER COMMUNITY',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

Widget customField({
  required String title,
  required String subTitle,
  required IconData icon,
  required Color iconColor,
  required VoidCallback onTap,
  required BuildContext context,
}) {
  return InkWell(
    onTap: onTap,
    child: customContainer(
      horizontalPadding: 14,
      child: Row(
        spacing: 10,
        children: [
          Icon(icon, color: iconColor, size: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 0,
            children: [
              Text(title, style: AppTextSize.titleSmall(context)),
              Text(subTitle, style: TextStyle(fontSize: 11)),
            ],
          ),
        ],
      ),
    ),
  );
}
