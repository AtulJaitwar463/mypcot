import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/widgets/custom_IllustrationCircle.dart';
import 'package:mypcot_app/core/widgets/custom_avatarStack.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/customer_badge.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/customer_box.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/growth_box.dart';

class CustomersCard extends StatelessWidget {
  final String illustrationSvgPath;
  final int newCustomerCount;
  final List<ImageProvider> newCustomerAvatars;
  final String growthPercentText;
  final int activeCustomerCount;
  final List<ImageProvider> activeCustomerAvatars;
  final VoidCallback onViewCustomersTap;

  const CustomersCard({
    super.key,
    required this.illustrationSvgPath,
    required this.newCustomerCount,
    required this.newCustomerAvatars,
    required this.growthPercentText,
    required this.activeCustomerCount,
    required this.activeCustomerAvatars,
    required this.onViewCustomersTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 280,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
       
          Positioned.fill(
            top: 20,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
              decoration: BoxDecoration(
                color: AppColors.success,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IllustrationCircle(svgPath: illustrationSvgPath),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: onViewCustomersTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.pink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'View Customers',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            right: 40,
            top: 0,
            child: NewCustomersBadge(
              count: newCustomerCount,
              avatars: newCustomerAvatars,
            ),
          ),

         
          Positioned(
            right: 10,
            top: 92,
            child: GrowthBox(percentText: growthPercentText),
          ),

         
          Positioned(
            right: 60,
            top: 176,
            child: ActiveCustomersBox(
              count: activeCustomerCount,
              avatars: activeCustomerAvatars,
            ),
          ),
          Positioned(
            right: 20,
            top: 200,
            child: AvatarStack(avatars: newCustomerAvatars, size: 40, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

