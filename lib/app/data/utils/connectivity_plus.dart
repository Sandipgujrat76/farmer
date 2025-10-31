import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_manager.dart';

class ConnectivityController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  var isConnected = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkConnection();
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> resultList) {
      if (resultList.isNotEmpty) {
        _updateConnectionStatus(resultList.first);
      } else {
        _updateConnectionStatus(ConnectivityResult.none);
      }
    });
  }

  Future<void> _checkConnection() async {
    final resultList = await _connectivity.checkConnectivity();
    if (resultList.isNotEmpty) {
      _updateConnectionStatus(resultList.first);
    } else {
      _updateConnectionStatus(ConnectivityResult.none);
    }
  }


  void _updateConnectionStatus(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      isConnected.value = false;
      showNoInternetDialog();
    } else {
      if (Get.isDialogOpen == true) {
        Get.back(); // Close the No Internet dialog if open
      }
      isConnected.value = true;
    }
  }

  void showNoInternetDialog() {
    if (Get.isDialogOpen != true) {
      Get.defaultDialog(
        title: "No Internet".tr,
        middleText: "Please check your internet connection.".tr,
        confirm:ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              Get.back();
              await _checkConnection();
            },
            child: Text("Retry".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700))
        ),
        barrierDismissible: false,
      );
    }
  }
}
