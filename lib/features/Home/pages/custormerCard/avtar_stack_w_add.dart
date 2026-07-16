
import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';

class AvatarStackWithAdd extends StatelessWidget {
  final List<ImageProvider> avatars;
  final double size;

  const AvatarStackWithAdd({required this.avatars, this.size = 34});

  @override
  Widget build(BuildContext context) {
    final totalCount = avatars.length + 1;
    return SizedBox(
      height: size,
      width: size + (totalCount - 1) * size * 0.62,
      child: Stack(
        children: [
          ...List.generate(avatars.length, (i) {
            return Positioned(
              left: i * (size * 0.62),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 2),
                  image: DecorationImage(image: avatars[i], fit: BoxFit.cover),
                ),
              ),
            );
          }),
          Positioned(
            left: avatars.length * (size * 0.62),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: AppColors.black, width: 2),
              ),
              child: Icon(Icons.add, size: 12, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
