import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/shared/widgets/customButton_widget.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';

import '../../../../core/utils/app_toast.dart';
import '../view_model/auth_provider.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    const Color primaryRed = Color(0xFFE53945);
    const Color navy = Color(0xFF172B4D);
    const Color lightPink = Color(0xFFFFF1F2);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 25),

              // Logo
              CircleAvatar(
                backgroundColor: lightPink,
                radius: 55,
                child: Icon(
                  Icons.bloodtype_rounded,
                  color: primaryRed,
                  size: 68,
                ),
              ),

              const SizedBox(height: 15),

              Text('MediKeep', style: AppTextSize.headingLarge(context)),

              const SizedBox(height: 5),

              Text(
                'Donate • Request',
                style: AppTextSize.greyTextSmall(context),
              ),

              const SizedBox(height: 45),

              Text(
                'Welcome to MediKeep!',
                textAlign: TextAlign.center,
                style: AppTextSize.headingLarge(context),
              ),

              const SizedBox(height: 12),

              Text(
                'Together, we can save lives and build '
                'a healthier community.',
                textAlign: TextAlign.center,
                style: AppTextSize.greyTextMedium(context),
              ),

              const SizedBox(height: 30),

              // // Google Button
              // InkWell(
              //   onTap: (){
              //     AppToast.showToast('Coming Soon');
              //   },
              //   child: customContainer(
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         const Text(
              //           'G',
              //           style: TextStyle(
              //             fontSize: 22,
              //             fontWeight: FontWeight.bold,
              //             color: Color(0xFF4285F4),
              //           ),
              //         ),
              //         const SizedBox(width: 12),
              //         const Text(
              //           'Continue with Google',
              //           style: TextStyle(
              //             fontSize: 15,
              //             fontWeight: FontWeight.w600,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              const SizedBox(height: 0),

              // Guest Button
              customButton(
                buttonColor: Colors.redAccent,
                isOpacity: false,
                title: 'Continue as Guest',
                onTap: () async {
                  await ref.read(authProvider.notifier).anonymousLogin();
                  AppToast.showToast("Guest login successful!");
                  if (!context.mounted) return;
                  context.go('/community');
                },
                context: context,
              ),

              const SizedBox(height: 20),

              // Privacy Text
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, color: Colors.grey, size: 16),
                  SizedBox(width: 7),
                  Text(
                    'Your data is safe and secure with MediKeep.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),

              Spacer(),

              const Icon(Icons.favorite, color: primaryRed, size: 22),

              const SizedBox(height: 8),

              const Text(
                'A HEALTHIER COMMUNITY',
                style: TextStyle(
                  color: navy,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
