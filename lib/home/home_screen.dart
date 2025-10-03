import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solar_system_app/core/assets/model/planet.dart';
import 'package:solar_system_app/home/widgets/header_widget.dart';
import '../core/assets/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../planet_details/planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 static const String routeName= 'Home-Screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController = PageController(initialPage: 0);
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      if (pageController.page! % 1 == 0) {
        setState(() {
          selectedIndex = pageController.page!.toInt();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: Column(
          children: [
            HeaderWidget(),
            Expanded(
              child: PageView.builder(
                controller: pageController ,
                itemBuilder: (context, index) {
                  return Image.asset(Planet.planets[index % 9].imagePath);
                },
                // itemCount: Planet.planets.length,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilledButton(
                  onPressed: () {

                      pageController.animateToPage(
                        selectedIndex - 1,
                        duration: Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                      );

                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded),
                ),
                Text(
                  Planet.planets[selectedIndex % 9].name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
                FilledButton(
                  onPressed: () {

                      pageController.animateToPage(
                        selectedIndex + 1,
                        duration: Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                      );

                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                  ),
                  child: Icon(Icons.arrow_forward_ios_rounded),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: FilledButton(
                  style: FilledButton.styleFrom(
                    foregroundColor: AppColors.white,
                    backgroundColor: AppColors.red,
                    padding: REdgeInsets.all(16),
                    textStyle: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.w600,),
                  ),
                  onPressed: (){

                  }, child: InkWell(
                onTap:(){ Navigator.pushNamed(context, PlanetDetailsScreen.routeName, arguments: Planet.planets[selectedIndex % 9] );},
                    child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                    Text('${AppStrings.explore} ${Planet.planets[selectedIndex % 9].name}'),
                    Icon(Icons.arrow_forward_ios_sharp)
                                    ],
                                  ),
                  ) ),
            )
          ],
        ),
      ),
    );
  }
}

