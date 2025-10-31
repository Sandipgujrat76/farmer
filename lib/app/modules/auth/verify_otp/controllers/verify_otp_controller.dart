import 'dart:async';
import 'dart:convert';

import 'package:farmer_app/app/domain/entities/onboarding/stage10_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage10_usecase.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage9_usecase.dart';
import 'package:farmer_app/app/modules/auth/input_phoneno/controllers/input_phoneno_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/url_endpoints.dart';
import '../../../../domain/entities/onboarding/stage9_request_model.dart';
import '../../../../domain/services/auth_services/api_service.dart';
import '../../../../widgets/custom_snacbar.dart';

class VerifyOtpController extends GetxController {
  final InputPhonenoController emailController = Get.find<InputPhonenoController>();
  String email = '';
  String password = '';
  var phoneNo = ''.obs;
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

  final SubmitPHONEOTP useCase;
  final SubmitStage useStageCase;

  VerifyOtpController(this.useCase,this.useStageCase);

  var isLoading = false.obs;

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
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> submitPhoneOTP(String otp) async {
    isLoading.value = true;
    try {
      var email= await CrudManager.getEmail();
      final request = OnboardingRequestStage9(stage: "phone-otp-verfy", email: '$email',otp: int.parse(otp),phone_number: phoneNo.value);
      debugPrint('netWorkPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        //isLoading.value=false;
        submitLastStage();
        //CustomSnackbar.showSuccess("Success", response.data['message'] ?? "Email added!");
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

  Future<void> submitLastStage() async {
    isLoading.value = true;
    try {
      var email= await CrudManager.getEmail();
      final request = OnboardingRequestStage10(stage: "user-register", email: '$email');
      debugPrint('netWorkPayLoad: ${request}');
      final ApiResponse response = await useStageCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        fetchCUserDetails();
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
    emailController.submitPhone(onboardingEmail.value,false);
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


  Future<void> fetchCUserDetails() async {
    try {
      var email= await CrudManager.getEmail();
      final response = await ApiService.getWithBody(
        "${UrlManager.getUserInfo}",
        {
          "email": '$email',
        },
      );
      if (response!.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('userData: ${data}');

        await CrudManager.saveUser({
          'userId': data['username'],
          'name': '${data['given_name']} ${data['family_name']}',
          'email': data['email'],
          'phone': data['phone_number'],
          'company': data['company']??'',
          'country': data['country']??'',
          'group': data['groups'][0],
          'userType': data['user_type'],
          'picture': data['picture'] ?? '',
          // 'Locality': data['Locality'] ?? '',
          'Address1': data['Address1'] ?? '',
          'Address2': data['Address2'] ?? '',
          'District': data['District'] ?? '',
          'SubDistrict': data['SubDistrict'] ?? '',
          'State': data['State'] ?? '',
          'PinCode': data['PinCode'] ?? '',
          'aadhaar_number': data['aadhaar_number'] ?? '',
          'pan': data['pan'] ?? '',
        });


        Get.toNamed('/success-page',arguments: {
          'coming_from':'phone_otp'
        });
      } else {
        debugPrint('userData: Not Found1');
        CustomSnackbar.showError("Error", "Failed to load userData: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint('userData: Not Found2');
      CustomSnackbar.showError("Exception", "Something went wrong: $e");
    }
  }

}
