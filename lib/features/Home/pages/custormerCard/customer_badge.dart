import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/features/Home/pages/custormerCard/avtar_stack_w_add.dart';

class NewCustomersBadge extends StatelessWidget {
  final int count;
  final List<ImageProvider> avatars;

  const NewCustomersBadge({required this.count, required this.avatars});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 70,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.pink,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  children: [
                    TextSpan(
                      text: '$count ',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const TextSpan(text: 'New customers'),
                  ],
                ),
              ),

              Positioned(
                left: 20,
                bottom: -50,
                child: AvatarStackWithAdd(avatars: avatars, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}