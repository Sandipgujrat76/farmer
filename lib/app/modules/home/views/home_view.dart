import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../data/utils/assets_manager.dart';
import '../../../data/utils/color_manager.dart';
import '../../../data/widgets/app_text.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        leading: null,
        backgroundColor: ColorManager.accent,
        title: Row(
          children: [
            Image.asset(AssetsManager.app_log, height: 40),
            Spacer(),
            Row(
              children: [
                // GestureDetector(
                //   onTap: () {
                //     //controller.changeTabIndex(5);
                //   },
                //   child: Container(
                //     width: 32,
                //     height: 32,
                //     decoration: BoxDecoration(
                //       shape: BoxShape.circle,
                //       color: ColorManager.grey,
                //     ),
                //     child: Padding(
                //       padding: const EdgeInsets.all(6.0),
                //       child: Icon(
                //         Icons.home,
                //         size: 20,
                //         color: ColorManager.primary,
                //       ),
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 10),
                Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorManager.grey
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Image.asset(AssetsManager.bell,width: 18,height: 18,color: ColorManager.primary,),
                    )),
              ],
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Obx(() => controller.pages[controller.selectedIndex.value]),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomAppBar(
            color: Colors.white,
            padding: EdgeInsets.zero,
            child: Container(
              height: 55, // Adjust height as needed
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavItem(Icons.home, 0),
                  _buildNavItem(Icons.bar_chart, 1),
                  _buildNavItem(Icons.notifications_none, 2),
                  _buildNavItem(Icons.settings, 3),
                  _buildNavItem(Icons.menu, 4),
                ],
              ),
            ),
          ),
        ),
      ),

    );
  }

  Widget _buildNavItem(var icon, int index) {
    //final DashboardController dashController = Get.put(DashboardController());
    return Obx(
          () => IconButton(
        icon:Icon(icon,size: 28,
          color: controller.selectedIndex.value == index ? ColorManager.primary :controller.selectedIndex.value == index && controller.selectedIndex.value==4? Colors.red:Colors.grey,
        ),
        onPressed: () {
          controller.changeTabIndex(index);
          // dashController.isLocationAllowed.value && index!=0? controller.changeTabIndex(index):Get.toNamed(Routes.FARMER_D2);
          // dashController.isLocationAllowed.value?debugPrint('currentIndex: ${index}'):debugPrint('Location Not Allowed!');
        },
      ),
    );
  }
}
