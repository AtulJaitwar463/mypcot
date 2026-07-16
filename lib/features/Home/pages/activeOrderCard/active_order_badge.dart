
import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/widgets/custom_avatarStack.dart';

class ActiveOrdersBadge extends StatelessWidget {
  final int count;
  final List<ImageProvider> avatars;
 
  const ActiveOrdersBadge({required this.count, required this.avatars});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 90,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
      decoration: BoxDecoration(
        color: AppColors.coral,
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
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.35,
              ),
              
              children: [
                const TextSpan(text: 'You have '),
                TextSpan(
                  text: '$count ',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 20),
                ),
                const TextSpan(text: 'active\norders from',),
              ],
            ),
          ),
         
          Positioned(
            left: 17,
            bottom: -50,
            child: AvatarStack(avatars: avatars, size: 45, color: AppColors.coral),
          ),
        ],
      ),
    );
  }
}