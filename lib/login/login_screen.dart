import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solar_system_app/core/assets/app_assets.dart';
import 'package:solar_system_app/core/assets/app_strings.dart';
import 'package:solar_system_app/core/theme/app_colors.dart';
import 'package:solar_system_app/home/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
 static const String routeName= 'Login-Screen';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      backgroundColor: AppColors.black,
        body: Stack(
          children: [
            Image.asset(AppAssets.half_planet,height: double.infinity,width: double.infinity,fit: BoxFit.cover,),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: FittedBox(
                          child: Text(AppStrings.exploreuni,
                          style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.white) ,
                          ),
                        ),
                      ),
                      Spacer(flex: 1,),

                    ],
                  ),


                ],
              ),
            ),
            Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: FilledButton(
                    style: FilledButton.styleFrom(
                      foregroundColor: AppColors.white,
                      backgroundColor: AppColors.red,
                      padding: REdgeInsets.all(16),
                      textStyle: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.w600,),
                    ),
                    onPressed: (){
                      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                    }, child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppStrings.explore),
                        Icon(Icons.arrow_forward_ios_sharp)
                      ],
                    ) )),
          ],
        ),
      ),
    );
  }
}
