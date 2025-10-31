import 'package:farmer_app/app/domain/entities/onboarding/stage8_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage8_usecase.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class InputPhonenoController extends GetxController {
  String email = '';
  final onboardingEmail=''.obs;
  RxBool isLoading = false.obs;
  RxString responseMessage = ''.obs;
  final phoneController = TextEditingController();
  var isValid = false.obs;

  void validatePhone(String value) {
    isValid.value = RegExp(r'^[6-9]\d{9}$').hasMatch(value.trim());
  }

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  final SubmitPHONE useCase;
  InputPhonenoController(this.useCase);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> submitPhone(String phone,bool isRoute) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage8(stage: "phone-setup", email: '$onboard_email',phone_number: phone);
      debugPrint('passwordPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        if(isRoute){
          Get.toNamed(Routes.VERIFY_OTP, arguments:
            {
              'coming_from':'phone_page',
              'mobile_number':phone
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
