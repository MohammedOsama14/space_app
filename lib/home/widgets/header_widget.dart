import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/assets/app_assets.dart';
import '../../core/assets/app_strings.dart';
import '../../core/theme/app_colors.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Image.asset(AppAssets.half_moon,width: double.infinity,),
        Positioned.fill(child:
        Container(
          padding: REdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient:
            LinearGradient(colors: [
              Colors.transparent,AppColors.black
            ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),

          ),
          child:  Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.explore,style: TextStyle(
                fontSize: 24.sp,fontWeight: FontWeight. w700,
                color: AppColors.white,
              ),),
              Row(
                children: [
                  Text(AppStrings.whichplanet,style: TextStyle(
                    fontSize: 24.sp,fontWeight: FontWeight. w700,
                    color: AppColors.white,
                  ),),
                ],
              )

            ],
          ),

        ),
        ),

      ],
    );
  }
}
