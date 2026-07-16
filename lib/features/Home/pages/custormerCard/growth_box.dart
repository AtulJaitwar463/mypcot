
import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';

class GrowthBox extends StatelessWidget {
  final String percentText;
  const GrowthBox({required this.percentText});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                percentText,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: AppColors.textPrimary,
                ),
              ),
              const Icon(Icons.arrow_upward, color: Colors.green, size: 25),
            ],
          ),
        ],
      ),
    );
  }
}
