import 'package:farmer_app/app/domain/entities/onboarding/stage5_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage5_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class VerifyAadharController extends GetxController {
  //TODO: Implement VerifyAadharController

  final count = 0.obs;
  var email = ''.obs;
  final onboardingEmail=''.obs;
  final focusNode = FocusNode();

  final aadharController = TextEditingController();
  var isAadharValid = false.obs;


  void _formatAndValidateAadhar() {
    String raw = aadharController.text.replaceAll(' ', '');
    email.value=raw;
    // Format with spaces after every 4 digits
    String formatted = raw.replaceAllMapped(RegExp(r".{1,4}"), (match) => "${match.group(0)} ").trimRight();

    // Prevents infinite loop
    if (formatted != aadharController.text) {
      final cursorPos = formatted.length;
      aadharController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: cursorPos),
      );
    }

    // Validate Aadhaar
    isAadharValid.value = RegExp(r"^\d{4} \d{4} \d{4}$").hasMatch(formatted);
  }

  RxBool isLoading = false.obs;

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  final SubmitAadharCase useCase;
  VerifyAadharController(this.useCase);

  @override
  void onInit() {
    super.onInit();
    aadharController.addListener(_formatAndValidateAadhar);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> submitAadhar(String aadhar,bool isRoute) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage5(stage: "aadhaar-otp", email: '$onboard_email',aadhaarNumber: email.value);
      debugPrint('aadharPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        if(isRoute){
          Get.toNamed(Routes.AADHAR_OTP, arguments:
          {
            'coming_from':'aadhar_page',
            'aadharNumber':aadhar
          }
          );
        }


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

}
