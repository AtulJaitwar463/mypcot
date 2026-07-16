import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/constants/app_images.dart';
import 'package:mypcot_app/core/widgets/svg_icon.dart';
import 'package:mypcot_app/features/Home/pages/activeOrderCard/active_orders_card.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/customer_card.dart';
import 'package:mypcot_app/features/Home/pages/subsciptionCard/subsription_card.dart';

class Dashboardsection extends StatelessWidget {
  const Dashboardsection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal, // NEW
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OrdersCard(
            illustrationImage: AppImages.ordersillustration,
            activeOrderCount: 3,
            activeAvatars: [
              AssetImage(AppImages.allu),
              AssetImage(AppImages.srk),
              AssetImage(AppImages.salman),
            ],
            pendingCount: 2,
            pendingAvatars: [
              AssetImage(AppImages.rashmika),
              AssetImage(AppImages.madhuri),
            ],
            onOrdersTap: () {},
          ),
          const SizedBox(width: 20),

          SubscriptionsCard(
            illustrationSvgPath: AppImages.subscriptionsillustration,
            deliveryCount: 3,
            deliveryAvatars: [
              AssetImage(AppImages.madhuri),
              AssetImage(AppImages.allu),
              AssetImage(AppImages.rashmika),
            ],
            activeSubscriptionCount: 10,
            pendingDeliveryCount: 119,
            onSubscriptionsTap: () {},
          ),
          const SizedBox(width: 20),
          CustomersCard(
            illustrationSvgPath: AppImages.customersillustration,
            newCustomerCount: 15,
            newCustomerAvatars: [
              AssetImage(AppImages.srk),
              AssetImage(AppImages.allu),
              AssetImage(AppImages.madhuri),
            ],
            growthPercentText: '1.8%',
            activeCustomerCount: 10,
            activeCustomerAvatars: [
              AssetImage(AppImages.rashmika),
              AssetImage(AppImages.salman),
            ],
            onViewCustomersTap: () {},
          ),
          
        ],
      ),
    );
  }
}
