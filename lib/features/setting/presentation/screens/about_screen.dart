import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/app_color.dart';
import 'package:medikeep/core/constant/text_size.dart';
import 'package:medikeep/shared/widgets/customContainer_widget.dart';
import 'package:medikeep/shared/widgets/customListTile_widget.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About MediKeep')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customContainer(
                child: Column(
                  spacing: 5,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.redAccent.withValues(alpha: 0.25),
                      child: Icon(
                        Icons.medical_services,
                        color: Colors.red,
                        size: 35,
                      ),
                    ),
                    Text('MediKeep', style: AppTextSize.headingLarge(context)),
                    Text(
                      'Your Health,Organized.',
                      style: AppTextSize.greyTextMedium(context),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1F2),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'HEALTH  •  CARE  •  COMMUNITY',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              customContainer(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Text(
                        'ABOUT THE APP',
                        style: AppTextSize.titleSmall(context),
                      ),
                      Text(
                        'MediKeep helps you manage your medicines, '
                        'track expiry dates, receive timely reminders, '
                        'and connect with your community for blood '
                        'donation and requests.\n\n'
                        'Our goal is to make everyday health management '
                        'simpler and more convenient.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),

              customContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'WHAT YOU CAN DO',
                      style: AppTextSize.titleLarge(context),
                    ),
                    customListTile(
                      icon: Icons.medication_rounded,
                      color: const Color(0xFF4A80C2),
                      title: 'Medicine Management',
                      subtitle: 'Keep your medicines organized.',
                    ),
                    _divider(),
                    customListTile(
                      icon: Icons.notifications_active_rounded,
                      color: const Color(0xFF43A66B),
                      title: 'Smart Reminders',
                      subtitle: 'Stay informed about medicine expiry.',
                    ),
                    _divider(),
                    customListTile(
                      icon: Icons.bloodtype_rounded,
                      color: Colors.red,
                      title: 'Blood Community',
                      subtitle: 'Connect through blood donation requests.',
                    ),
                    _divider(),
                    customListTile(
                      icon: Icons.search_rounded,
                      color: const Color(0xFF9B72C5),
                      title: 'Medicine Information',
                      subtitle: 'Explore useful medicine details.',
                    ),
                  ],
                ),
              ),

              customContainer(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 5,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Health, Our Priority.',
                        style: AppTextSize.titleLarge(context),
                      ),
                      Text(
                        'We believe that better medicine management '
                        'and community support can make a positive '
                        'difference in people’s lives.',
                        style: AppTextSize.greyTextMedium(context),
                      ),
                    ],
                  ),
                ),
              ),
              customContainer(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'APP INFORMATION',
                        style: AppTextSize.titleLarge(context),
                      ),
                      _infoRow('App Name', 'MediKeep', context),
                      _divider(),
                      _infoRow('Version', '1.0.0', context),
                      _divider(),
                      _infoRow('Platform', 'Flutter', context),
                      _divider(),
                      _infoRow('Developer', 'MediKeep Team', context),
                    ],
                  ),
                ),
              ),

              // Footer
              Center(
                child: Column(
                  spacing: 5,
                  children: [
                    const Icon(Icons.favorite, color: Colors.red, size: 22),
                    Text(
                      'Made with care for a healthier community.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColor.greyText, fontSize: 12),
                    ),
                    Text(
                      '© ${DateTime.now().year} MediKeep',
                      style: TextStyle(color: AppColor.greyText, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Information Row
  Widget _infoRow(String title, String value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Text(title, style: AppTextSize.greyTextMedium(context)),
          const Spacer(),
          Text(value, style: AppTextSize.titleSmall(context)),
        ],
      ),
    );
  }

  Widget _divider() {
    return const Divider(height: 1, color: Color(0xFFF0EDF0));
  }
}
