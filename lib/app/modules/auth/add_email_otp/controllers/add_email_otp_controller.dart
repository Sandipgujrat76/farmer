import 'dart:async';
import 'dart:convert';

import 'package:farmer_app/app/domain/entities/onboarding/stage2_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage2_usecase.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/stage_navigator.dart';
import '../../../../domain/usecases/onboading_usecase/stage1_usecase.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';
import '../../add_email/controllers/add_email_controller.dart';



class AddEmailOtpController extends GetxController {
  final AddEmailController emailController = Get.find<AddEmailController>();
  String email = '';
  String password = '';
  var onboardingEmail=''.obs;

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

  final SubmitEmailOTPUseCase useCase;

  AddEmailOtpController(this.useCase);

  var isLoading = false.obs;

  @override
  void onInit() {
    for (int i = 0; i < otpControllers.length; i++) {
      otpControllers[i].addListener(() {
        otpValues[i] = otpControllers[i].text;
        update();
      });
    }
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

  String get formattedTime {
    int minutes = secondsRemaining.value ~/ 60;
    int seconds = secondsRemaining.value % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    var email= await CrudManager.getEmail();
    onboardingEmail.value='$email';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  Future<void> submitEmailOTP(String otp) async {
    isLoading.value = true;
    try {
      final request = OnboardingRequestStage2(stage: "email-otp-verfy", email: onboardingEmail.value,otp: int.parse(otp));
      debugPrint('netWorkPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        // StageNavigator.navigateBasedOnStage(
        //     response.data['stg'], comingFrom: 'email_otp');

        Get.toNamed('/success-page',arguments: {
          'coming_from':'email_otp'
        });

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

  void onResendEmailPressed() {
    emailController.submitEmail(onboardingEmail.value,false);
  }


}
