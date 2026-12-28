import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../data/services/onboarding_service.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _finishOnboarding(BuildContext context) async {
    await OnboardingService().completeOnboarding();

    if (context.mounted) {
      context.go('/home');
    }
  }

  /// Layered modern icon hero with soft outer rings & shadow
  Widget _buildHeroIcon({
    required IconData icon,
    required Color primaryColor,
    required Color lightBgColor,
    IconData? secondaryIcon,
  }) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft outer ring
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: lightBgColor.withOpacity(0.55),
            ),
          ),
          // Middle ring
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: lightBgColor,
            ),
          ),
          // Main floating card
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.18),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 62,
              color: primaryColor,
            ),
          ),
          // Floating accent badge
          if (secondaryIcon != null)
            Positioned(
              top: 32,
              right: 28,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Icon(
                  secondaryIcon,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Small pill chip shown below the body text
  Widget _buildFeatureChip(String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  PageDecoration _pageDecoration(Color tintColor) {
    return PageDecoration(
      titleTextStyle: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: Color(0xFF1A1C29),
        letterSpacing: -0.5,
        height: 1.2,
      ),
      bodyTextStyle: const TextStyle(
        fontSize: 15,
        color: Color(0xFF6B7280),
        height: 1.55,
      ),
      boxDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            tintColor.withOpacity(0.45),
            Colors.white,
            Colors.white,
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
      imageFlex: 3,
      bodyFlex: 2,
      imagePadding: const EdgeInsets.only(top: 48, bottom: 10),
      contentMargin: const EdgeInsets.symmetric(horizontal: 24),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryPurple = Colors.deepPurple;
    const bloodRed = Color(0xFFE53935);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: IntroductionScreen(
          globalBackgroundColor: Colors.white,
          allowImplicitScrolling: true,
          pages: [
            PageViewModel(
              title: 'Manage Your\nMedicines',
              bodyWidget: Column(
                children: [
                  const Text(
                    'Keep all your prescriptions, dosages, and daily schedules organized in one simple place.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                      height: 1.55,
                    ),
                  ),
                  _buildFeatureChip('Smart Medicine Tracking', primaryPurple),
                ],
              ),
              image: _buildHeroIcon(
                icon: Icons.medication_rounded,
                primaryColor: primaryPurple,
                lightBgColor: const Color(0xFFEDE9FE),
                secondaryIcon: Icons.alarm_rounded,
              ),
              decoration: _pageDecoration(const Color(0xFFEDE9FE)),
            ),
            PageViewModel(
              title: 'Medicine\nSafety First',
              bodyWidget: Column(
                children: [
                  const Text(
                    'Explore useful medicine details, stay informed, and keep your health routine safe every day.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                      height: 1.55,
                    ),
                  ),
                  _buildFeatureChip('Verified Health Info', const Color(0xFF4F46E5)),
                ],
              ),
              image: _buildHeroIcon(
                icon: Icons.health_and_safety_rounded,
                primaryColor: const Color(0xFF4F46E5),
                lightBgColor: const Color(0xFFE0E7FF),
                secondaryIcon: Icons.check_rounded,
              ),
              decoration: _pageDecoration(const Color(0xFFE0E7FF)),
            ),
            PageViewModel(
              title: 'Blood Donor\nCommunity',
              bodyWidget: Column(
                children: [
                  const Text(
                    'Browse urgent blood requests anytime with no login needed. Sign in only when you post.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                      height: 1.55,
                    ),
                  ),
                  _buildFeatureChip('Save Lives Nearby', bloodRed),
                ],
              ),
              image: _buildHeroIcon(
                icon: Icons.bloodtype_rounded,
                primaryColor: bloodRed,
                lightBgColor: const Color(0xFFFEE2E2),
                secondaryIcon: Icons.favorite_rounded,
              ),
              decoration: _pageDecoration(const Color(0xFFFEE2E2)),
            ),
          ],

          onDone: () => _finishOnboarding(context),
          onSkip: () => _finishOnboarding(context),

          showSkipButton: true,
          skipOrBackFlex: 0,
          nextFlex: 0,

          skip: const Text(
            'Skip',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B7280),
              fontSize: 15,
            ),
          ),

          next: Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: primaryPurple,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x40673AB7),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),

          done: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            decoration: BoxDecoration(
              color: bloodRed,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: bloodRed.withOpacity(0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Text(
              'Get Started',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ),

          curve: Curves.easeOutCubic,
          controlsMargin: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          dotsDecorator: const DotsDecorator(
            activeColor: primaryPurple,
            color: Color(0xFFD1D5DB),
            size: Size(8, 8),
            activeSize: Size(24, 8),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
        ),
      ),
    );
  }
}