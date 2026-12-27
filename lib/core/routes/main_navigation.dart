import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../constant/app_color.dart';
import '../constant/text_size.dart';

class MainNavigation extends StatelessWidget {
  final Widget child;

  const MainNavigation({super.key, required this.child});

  int _getIndex(String location) {
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/medicineScreen')) return 1;
    if (location.startsWith('/alert')) return 2;
    if (location.startsWith('/community')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    return Scaffold(
      body: child,
      bottomNavigationBar: CustomNavigation(
        currentIndex: _getIndex(location),
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              context.go('/medicineScreen');
              break;
            case 2:
              context.go('/alert');
              break;
            case 3:
              context.go('/community');
              break;
          }
        },
      ),
    );
  }
}

class CustomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.072,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: AppColor.mainColor.withValues(alpha: 0.12)),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildItem(
              icon: FontAwesomeIcons.house,
              title: 'Home',
              index: 0,
              context: context,
            ),
            _buildItem(
              icon: FontAwesomeIcons.boxesStacked,
              title: 'Medicine',
              index: 1,
              context: context,
            ),
            _buildItem(
              icon: FontAwesomeIcons.bell,
              title: 'Alerts',
              index: 2,
              context: context,
            ),
            _buildItem(
              icon: FontAwesomeIcons.handHoldingMedical,
              title: 'Community',
              index: 3,
              context: context,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem({
    required FaIconData icon,
    required String title,
    required int index,
    required BuildContext context,
  }) {
    final isSelected = currentIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            isSelected
                ? FaIcon(icon, color: AppColor.mainColor, size: 20)
                : FaIcon(icon, color: Colors.grey, size: 18),
            Text(
              title,
              style: AppTextSize.bodyBold(
                context,
              ).copyWith(color: isSelected ? AppColor.mainColor : Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
