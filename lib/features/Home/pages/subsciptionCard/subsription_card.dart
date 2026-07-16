import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/widgets/custom_IllustrationCircle.dart';
import 'package:mypcot_app/core/widgets/custom_avatarStack.dart';
import 'package:mypcot_app/features/Home/pages/subsciptionCard/delivery_badge.dart';
import 'package:mypcot_app/features/Home/pages/subsciptionCard/state_box.dart';


class SubscriptionsCard extends StatelessWidget {
  final String illustrationSvgPath;
  final int deliveryCount;
  final List<ImageProvider> deliveryAvatars;
  final int activeSubscriptionCount;
  final int pendingDeliveryCount;
  final VoidCallback onSubscriptionsTap;

  const SubscriptionsCard({
    super.key,
    required this.illustrationSvgPath,
    required this.deliveryCount,
    required this.deliveryAvatars,
    required this.activeSubscriptionCount,
    required this.pendingDeliveryCount,
    required this.onSubscriptionsTap,
  });

  
 

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 290,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
         
          Positioned.fill(
            top: 20,
            child: Container(
              padding: const EdgeInsets.fromLTRB(30, 40, 24, 24),
              decoration: BoxDecoration(
                color: AppColors.warning,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IllustrationCircle(svgPath: illustrationSvgPath),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: ElevatedButton(
                      onPressed: onSubscriptionsTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Subscriptions',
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
            child: DeliveriesBadge(
              count: deliveryCount,
              avatars: deliveryAvatars,
            ),
          ),

          Positioned(
            right: 40,
            top: 100,
            child: StatBox(
              count: activeSubscriptionCount,
              label: 'Active',
              sublabel: 'Subscriptions',
            ),
          ),

          Positioned(
            right: 20,
            top: 190,
            child: StatBox(
              count: pendingDeliveryCount,
              label: 'Pending',
              sublabel: 'Deliveries',
            ),
          ),
        ],
      ),
    );
  }
}

