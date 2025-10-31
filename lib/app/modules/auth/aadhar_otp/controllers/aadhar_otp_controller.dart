import 'dart:async';

import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage4_usecase.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage6_usecase.dart';
import 'package:farmer_app/app/modules/auth/verify_aadhar/controllers/verify_aadhar_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../domain/entities/onboarding/stage6_request_model.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class AadharOtpController extends GetxController {
  final VerifyAadharController aadharController = Get.find<VerifyAadharController>();

  String email = '';
  String password = '';
  var aadharNumber=''.obs;

  final otpControllers = List.generate(6, (_) => TextEditingController());
  final focusNodes = List.generate(6, (_) => FocusNode());
  final otpValues = List.filled(6, '').obs;
  final otpFilled = false.obs;

  void updateOtp(int index, String value, BuildContext context) {
    otpValues[index] = value;

    // Move to next field if not last and value is not empty
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }

    // Move back if cleared and not first
    else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }

    // Check if all values are filled
    otpFilled.value = otpValues.every((element) => element.isNotEmpty);
  }

  void handleBackspace(int index) {
    if (otpControllers[index].text.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  String get fullOtp => otpValues.join();

  RxInt secondsRemaining = 270.obs; // 4 min 30 sec (270 seconds)
  Timer? _timer;


  RxBool isLoading = false.obs;

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  final SubmitAadharOTP useCase;
  AadharOtpController(this.useCase);


  @override
  void onInit() {
    super.onInit();
    startTimer();
  }


  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    int minutes = secondsRemaining.value ~/ 60;
    int seconds = secondsRemaining.value % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void onReady() {
    super.onReady();
    final args = Get.arguments;
    aadharNumber.value=args['aadharNumber'];
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> submitAadharOTP(int otp) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage6(stage: "aadhaar-otp-verfy", email: '$onboard_email',otp: otp);
      debugPrint('passwordPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);

        Get.toNamed('/success-page',arguments: {
          'coming_from':'aadhar_otp'
        });

        // Get.toNamed(Routes.AADHAR_OTP, arguments:
        //   {
        //     'coming_from':'aadhar_otp',
        //     //'aadharNumber':aadhar
        //   }
        // );

        CustomSnackbar.showSuccess("Success", response.data['message'] ?? "Email added!");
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

  void startResendTimer() {
    secondsRemaining.value = 270;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        _timer?.cancel();
      }
    });
  }

  void onResendOTPPressed() {
    aadharController.submitAadhar(aadharNumber.value.trim(),false);
  }

}
