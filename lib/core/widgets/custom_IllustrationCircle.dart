import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';

class IllustrationCircle extends StatelessWidget {
  final String svgPath;
  const IllustrationCircle({required this.svgPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        color: AppColors.circlePink,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(svgPath, height: 140, fit: BoxFit.fill),
    );
  }
}