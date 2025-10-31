import 'package:farmer_app/app/modules/main/account/views/account_view.dart';
import 'package:farmer_app/app/modules/main/dashboard/views/dashboard_view.dart';
import 'package:farmer_app/app/modules/main/notification/views/notification_view.dart';
import 'package:farmer_app/app/modules/main/settings/views/settings_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/language_change_widget.dart';
import '../../main/stat/views/stat_view.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;
  final carouselIndex = 0.obs;

  final List<Widget> pages = [
    DashboardView(),
    StatView(),
    NotificationView(),
    SettingsView(),
    AccountView(),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }

  var selectedLanguage = "EN".obs;
  final List<String> languages = ["EN", "SP", "FR", "GE", "HI"];

  void updateLanguage(String language) {
    selectedLanguage.value = language;
  }

  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Map<String, dynamic>> courses = [
    {'icon': Icons.check_circle, 'title': "Completed"},
    {'icon': Icons.build, 'title': "Pending"},
    {'icon': Icons.book, 'title': "Assignments"},
    {'icon': Icons.star, 'title': "Certificates"}, // Add more if needed
  ];

  final isLocationAllowed = false.obs;
  var currentLocation = "Unknown".obs;
  var currentLocation1 = "Unknown".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void handleMenuTap(String title) {
    switch (title) {
      case 'Learning':
      //changePage(1);
      //farmerController.searchController.dispose();
        break;

      case 'Farmers':
        selectedIndex.value=1;
        changeTabIndex(1);
        break;
      case 'Stock':
        selectedIndex.value=2;
        changeTabIndex(2);
        break;
      case 'My Profile':
        Get.toNamed(Routes.MY_PROFILE);
        break;
      case 'Frequently Asked Questions':
        Get.toNamed(Routes.FAQ);
        break;
      case 'Contact Us':
        Get.toNamed(Routes.CONTACT_US);
        break;
      case 'Change Language':
        showLanguageBottomSheet(Get.context!);
        break;
      case 'Our Story':
        //Get.to(InAppBrowserPage(title:"Our Story".tr, url: 'https://grains.global/about-us'));
        break;

      default:
        Get.snackbar(
          "Navigation",
          "Tapped on $title",
          snackPosition: SnackPosition.BOTTOM,
        );
    }
  }

  void showLanguageBottomSheet(BuildContext context) {
    Get.bottomSheet(
      LanguageBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }


}
