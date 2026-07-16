
import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/widgets/custom_avatarStack.dart';

class DeliveriesBadge extends StatelessWidget {
  final int count;
  final List<ImageProvider> avatars;

  const DeliveriesBadge({required this.count, required this.avatars});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 80,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.white, fontSize: 14),
              children: [
                TextSpan(
                  text: count.toString().padLeft(2, '0'),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20),
                ),
                const TextSpan(text: '  deliveries'),
              ],
            ),
          ),
          // avatars overflow below the badge's bottom edge
          Positioned(
            left: 20,
            bottom: -50,
            child: AvatarStack(avatars: avatars, size: 45),
          ),
        ],
      ),
    );
  }
}
