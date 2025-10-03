import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solar_system_app/core/assets/app_strings.dart';
import '../core/assets/app_assets.dart';
import '../core/assets/model/planet.dart';
import '../core/theme/app_colors.dart';
import '../home/widgets/info_widget.dart';

class PlanetDetailsScreen extends StatefulWidget {
  const PlanetDetailsScreen({super.key});
  static const String routeName = 'Planet-Details-Screen';

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  Flutter3DController controller = Flutter3DController();

  @override
  Widget build(BuildContext context) {
    final Planet planet = ModalRoute.of(context)!.settings.arguments as Planet;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: Column(
          children: [
            Stack(
              children: [
                Image.asset(AppAssets.half_moon, width: double.infinity),
                Positioned.fill(
                  child: Container(
                    padding: REdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, AppColors.black],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Column(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          planet.name,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              planet.title,
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 36,
                  left: 8,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.red,
                      foregroundColor: AppColors.white,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: ListView(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Flutter3DViewer(
                        controller: controller,
                        src: 'assets/models/${planet.model}',
                      ),
                    ),
                    Text(AppStrings.about,style:
                      TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      )
                      ,),
                    SizedBox(
                      height: 16.h,

                    ),
                    Text(planet.about,style:
                      TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w300,
                        color: AppColors.white,
                      )
                      ,),
                    SizedBox(
                      height: 16.h,

                    ),
                   InfoWidget(title: AppStrings.distance,value: planet.distanceFromSun),
                   InfoWidget(title: AppStrings.length,value: planet.lengthOfDay),
                   InfoWidget(title: AppStrings.orbit_period,value: planet.orbitPeriod),
                   InfoWidget(title: AppStrings.radius,value: planet.radius),
                   InfoWidget(title: AppStrings.mass,value: planet.mass),
                   InfoWidget(title: AppStrings.gravity,value: planet.gravity),
                   InfoWidget(title: AppStrings.area,value: planet.surfaceArea),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
