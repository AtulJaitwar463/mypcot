import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';

class AvatarStack extends StatelessWidget {
  final List<ImageProvider> avatars;
  final Color color;
  final double size;

  const AvatarStack({required this.avatars, this.color = AppColors.blue, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size + (avatars.length - 1) * size * 0.62,
      child: Stack(
        children: List.generate(avatars.length, (i) {
          return Positioned(
            left: i * (size * 0.62),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2.5),
                image: DecorationImage(image: avatars[i], fit: BoxFit.cover),
              ),
            ),
          );
        }),
      ),
    );
  }
}
