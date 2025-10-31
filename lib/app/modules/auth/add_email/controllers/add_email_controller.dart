import 'dart:convert';

import 'package:farmer_app/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/stage_navigator.dart';
import '../../../../domain/entities/onboarding/stage1_request_model.dart';
import '../../../../domain/usecases/onboading_usecase/stage1_usecase.dart';
import '../../../../widgets/custom_snacbar.dart';

class AddEmailController extends GetxController {
  //TODO: Implement AddEmailController

  final count = 0.obs;
  var email = ''.obs;
  final TextEditingController emailController= TextEditingController();
  final FocusNode emailNode= FocusNode();

  final SubmitEmailUseCase useCase;

  AddEmailController(this.useCase);

  var isLoading = false.obs;

  var emailError = ''.obs;
  final RxBool acceptTerms = false.obs;

  void validateEmail(String value) {
    email.value = value;
    if (value.isEmpty) {
      emailError.value = 'Email cannot be empty';
    } else if (!GetUtils.isEmail(value)) {
      emailError.value = 'Enter a valid email';
    } else {
      emailError.value = '';
    }
  }

  bool get isEmailValid => emailError.value.isEmpty && email.value.isNotEmpty;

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

  Future<void> submitEmail(String email,bool isRoute) async {
    isLoading.value = true;
    try {
      final request = OnboardingRequest(stage: "email-setup", email: email);
      debugPrint('netWorkPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveEmail(email);
        await CrudManager.saveStage(response.data['stg']);

        if(isRoute){
          if(response.data['stg']==1){
            Get.toNamed(Routes.ADD_EMAIL_OTP,arguments: {
              'user_email':email
            });
          }else if(response.data['stg']>3){
            Get.offAllNamed(Routes.LOGIN);
          }else {
            StageNavigator.navigateBasedOnStage(
                response.data['stg'], comingFrom: 'user_email');
          }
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
