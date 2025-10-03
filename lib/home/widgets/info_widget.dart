import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/assets/app_strings.dart';
import '../../core/theme/app_colors.dart';

class InfoWidget extends StatelessWidget {
InfoWidget({super.key, required this.title,required this.value});
 String title;
 String value;
  @override
  Widget build(BuildContext context,) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 16.h,

        ),
        Text('$title, $value',style:
        TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        )
          ,),
      ],
    );
  }
}
