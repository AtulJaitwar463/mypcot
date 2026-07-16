import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/constants/app_icons.dart';
import 'package:mypcot_app/core/widgets/svg_icon.dart';

class OrderHistoryTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String timeText;
  final VoidCallback? onTap;
  final IconData trailingIcon;

  const OrderHistoryTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.timeText,
    this.onTap,
    this.trailingIcon = Icons.assignment_outlined,
  });


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        timeText,
                        style: const TextStyle(
                          color: AppColors.coral,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.coral,
                    size: 20,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: AppColors.coral,
                shape: BoxShape.circle,
                
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgIcon(
                  asset: AppIcons.newOrder,
                  
                  width: 30,
                  height: 30,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
