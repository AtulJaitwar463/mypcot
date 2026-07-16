import 'package:flutter/material.dart';
import 'package:mypcot_app/core/constants/app_colors.dart';
import 'package:mypcot_app/core/constants/app_icons.dart';
import 'package:mypcot_app/core/constants/app_images.dart';
import 'package:mypcot_app/core/constants/app_sizes.dart';
import 'package:mypcot_app/core/widgets/custom_text.dart';
import 'package:mypcot_app/core/widgets/svg_icon.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),
          Row(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgIcon(
                asset: AppIcons.menu,
                width: AppSizes.iconSize,
                height: AppSizes.iconSize,
              ),
              Spacer(),
              SvgIcon(
                asset: AppIcons.favorite,
                width: AppSizes.iconSize,
                height: AppSizes.iconSize,
              ),
              SizedBox(width: 10),
              Stack(
                children: [
                  SvgIcon(
                    asset: AppIcons.notification,
                    width: AppSizes.iconSize,
                    height: AppSizes.iconSize,
                  ),

                  Positioned(
                    right: 5,
                    top: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '2',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Image.asset(
                AppImages.profiles,
                width: 65,
                height: 65,
              ),
             
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  CustomText(
                    'Welcome, MyPCOT !!',
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                  CustomText(
                    '  here is your dashboard....',
                    fontSize: 20,
                    fontWeight: FontWeight.w100,
                    color: AppColors.grey,
                  ),
                ],
              ),
              SvgIcon(
                asset: AppIcons.search,
                width: AppSizes.iconSize,
                height: AppSizes.iconSize,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
