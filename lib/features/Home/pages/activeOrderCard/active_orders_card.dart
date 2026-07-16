
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/widgets/custom_IllustrationCircle.dart';
import 'package:mypcot_app/core/widgets/custom_avatarStack.dart';
import 'package:mypcot_app/features/Home/pages/activeOrderCard/active_order_badge.dart';
import 'package:mypcot_app/features/Home/pages/activeOrderCard/pending_box.dart';

class OrdersCard extends StatelessWidget {
  final String illustrationImage;
  final int activeOrderCount;
  final List<ImageProvider> activeAvatars;
  final int pendingCount;
  final List<ImageProvider> pendingAvatars;
  final VoidCallback onOrdersTap;
 
  const OrdersCard({
    super.key,
    required this.illustrationImage,
    required this.activeOrderCount,
    required this.activeAvatars,
    required this.pendingCount,
    required this.pendingAvatars,
    required this.onOrdersTap,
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
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  IllustrationCircle(svgPath: illustrationImage),
                  const Spacer(),
                 
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: ElevatedButton(
                      onPressed: onOrdersTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.coral,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Orders',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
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
            child: ActiveOrdersBadge(
              count: activeOrderCount,
              avatars: activeAvatars,
            ),
          ),
 
          Positioned(
            right: 45,
            top: 128,
            child: PendingBox(
              count: pendingCount,
              avatars: pendingAvatars,
            ),
          ),
        ],
      ),
    );
  }
}
 
 