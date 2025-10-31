import 'package:farmer_app/app/data/utils/color_manager.dart';
import 'package:farmer_app/app/domain/entities/onboarding/stage4_agrodetails_request_model.dart';
import 'package:farmer_app/app/domain/entities/onboarding/stage4_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage4_agro_usecase.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage4_usecase.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';
import '../../../../widgets/show_bottomsheet.dart';

class ScanQrController extends GetxController {
  var qrText = ''.obs;
  var qrResult = ''.obs;
  var isScanned = false.obs;

  // Method to scan QR Code
  // Future<void> scanQRCode() async {
  //   try {
  //     String scanResult = await FlutterBarcodeScanner.scanBarcode(
  //       '#ff6666', // Scanner overlay color
  //       'Cancel', // Cancel button text
  //       true, // Show flash icon
  //       ScanMode.QR, // Set scan mode to QR
  //     );
  //
  //     if (scanResult != '-1') { // '-1' means canceled
  //       qrResult.value = scanResult;
  //     }
  //   } catch (e) {
  //     qrResult.value = "Error scanning QR Code";
  //   }
  // }

  final qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? qrViewController;
  var scannedData = ''.obs;
  var agro_info={}.obs;
  var isFlashOn = false.obs;

  void onQRViewCreated(QRViewController controller) {
    qrViewController = controller;

    controller.scannedDataStream.listen((scanData) async {
      if (!isScanned.value && (scanData.code?.isNotEmpty ?? false)) {
        isScanned.value = true;

        // Pause the camera to avoid further scans
        await qrViewController?.pauseCamera();

        // Save scanned data
        scannedData.value = scanData.code!;

        // Optional: Show result briefly (you can replace this with Get.snackbar or vibration)
        _showResultDialog('Scanned ID: ${scannedData.value}');

        // Wait for user to see result (optional)
        await Future.delayed(Duration(seconds: 1));

        // Close scanner screen
        if (Get.isOverlaysOpen) Get.back();

        // Submit scanned result
        await fetchAgroQR(scannedData.value);

        // Reset scanner state after delay to allow re-scan if needed
        await Future.delayed(Duration(seconds: 1));
        isScanned.value = false;
      }
    });
  }


  // void onQRViewCreated(QRViewController qrController) {
  //   qrViewController = qrController;
  //
  //   qrController.scannedDataStream.listen((scanData) async {
  //     if (scannedData.value.isEmpty &&
  //         scanData.code != null &&
  //         scanData.format == BarcodeFormat.qrcode) {
  //
  //       scannedData.value = scanData.code!;
  //       await qrViewController?.pauseCamera();
  //       Get.back(); // Close scanner view
  //       await Future.delayed(Duration(milliseconds: 300));
  //       submitQR(scannedData.value);
  //     }
  //   });
  // }



  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    qrViewController?.toggleFlash();
  }

  RxBool isLoading = false.obs;

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  final SubmitQRCase useCase;
  final FetchAgroQRCase fetch_useCase;
  ScanQrController(this.useCase,this.fetch_useCase);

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
    qrViewController?.dispose();
    isScanned.value = false;
    super.onClose();
  }

  Future<void> submitQR(String id) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage4(stage: "agropreneur-verfy", email: '$onboard_email',agropreneurID: id);
      debugPrint('scanPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);
      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        Get.toNamed(Routes.VERIFY_AADHAR, arguments:
          {
            'coming_from':'aadhar_page',
            'agropreneurID':scannedData.value
          }
        );
        //scannedData.value='';
        //CustomSnackbar.showSuccess("Success", response.data['message'] ?? "QR added!");
      } else {
        debugPrint("Error: ${response.error}");
        CustomSnackbar.showError("Failed", response.error ?? "Something went wrong");
      }
    } catch (e) {
      CustomSnackbar.showError("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAgroQR(String id) async {
    isLoading.value = true;
    try {
      final request = OnboardingRequestStage4Agro(stage: "agropreneur-info",agropreneurID: id);
      debugPrint('scanPayLoad: ${request}');
      final ApiResponse response = await fetch_useCase.execute(request);
      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        agro_info.value=response.data;
        Get.back();
        CustomSnackbar.showSuccess("Success", response.data['message'] ?? "QR added!");
      } else {
        debugPrint("Error: ${response.error}");
        CustomSnackbar.showError("Failed", response.error ?? "Something went wrong");
      }
    } catch (e) {
      CustomSnackbar.showError("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  void _showResultDialog(String code) {
    // Use Get.dialog to show a simple AlertDialog:
    Get.dialog(
      AlertDialog(
        title: Text('Scanned QR Code'),
        content: Text(code,style: GoogleFonts.notoSans(fontSize: 18),),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              Get.back();
            },
            child: Text('OK', style: TextStyle(color: ColorManager.primary)),
          ),
        ],
      ),
      barrierDismissible: false, // force user to tap OK
    );
  }



}
