import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // NEW
import 'package:mypcot_app/core/constants/app_colors.dart';

class NavItemData {
  final String iconPath; 
  final String label;
  const NavItemData({required this.iconPath, required this.label});
}

class DashboardFab extends StatelessWidget {
  final VoidCallback onTap;
  const DashboardFab({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onTap,
      backgroundColor: AppColors.textPrimary,
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}

class DashboardBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavItemData> items;

  const DashboardBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final mid = (items.length / 2).ceil();
    final left = items.sublist(0, mid);
    final right = items.sublist(mid);

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 12,
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...List.generate(left.length, (i) => _navItem(left[i], i)),
            const SizedBox(width: 40),
            ...List.generate(
                right.length, (i) => _navItem(right[i], mid + i)),
          ],
        ),
      ),
    );
  }

  Widget _navItem(NavItemData item, int index) {
    final isSelected = index == currentIndex;
    final color = isSelected ? AppColors.textPrimary : Colors.grey.shade400;

    return InkWell(
      onTap: () => onTap(index),
      customBorder: const CircleBorder(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset( 
            item.iconPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}