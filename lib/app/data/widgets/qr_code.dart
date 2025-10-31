import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../../modules/auth/scan_qr/controllers/scan_qr_controller.dart';

class QRScannerView extends StatefulWidget {
  @override
  State<QRScannerView> createState() => _QRScannerViewState();
}


class _QRScannerViewState extends State<QRScannerView> {
  final controller = Get.find<ScanQrController>();

  @override
  void initState() {
    if(controller.agro_info.isNotEmpty){
      Get.back();
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Scanner'.tr),
        actions: [
          Obx(() => IconButton(
            icon: Icon(controller.isFlashOn.value
                ? Icons.flash_on
                : Icons.flash_off),
            onPressed: controller.toggleFlash,
          )),
        ],
      ),
      body: QRView(
        key: controller.qrKey,
        onQRViewCreated: controller.onQRViewCreated,
        formatsAllowed: [BarcodeFormat.qrcode],
        overlay: QrScannerOverlayShape(
          borderColor: Colors.blue,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: MediaQuery.of(context).size.width * 0.9,
        ),
      ),
    );
  }
}