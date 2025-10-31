import 'dart:convert';

import 'package:farmer_app/app/domain/entities/onboarding/stage3_request_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/stage_navigator.dart';
import '../../../../data/utils/token_manager.dart';
import '../../../../domain/usecases/onboading_usecase/stage3_usecase.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class ResetPasswordController extends GetxController {

  String email = '';
  var newPassword = ''.obs;
  var confirmPassword = ''.obs;
  var oldPassword = ''.obs;

  var newPasswordError = ''.obs;
  var confirmPasswordError = ''.obs;
  var oldPasswordError = ''.obs;


  final oldPasswordStrength = 0.0.obs;
  final newPasswordStrength = 0.0.obs;

  void validatePassword(String value, RxString password, RxString errorMessage, {bool isOldPassword = false}) {
    password.value = value;
    if (value.isEmpty) {
      errorMessage.value = 'Password cannot be empty';
    } else if (value.length < 8) {
      errorMessage.value = 'Password must be at least 8 characters';
    } else {
      errorMessage.value = '';
    }

    // Update the correct strength indicator
    if (isOldPassword) {
      updatePasswordStrength(value, oldPasswordStrength);
    } else {
      updatePasswordStrength(value, newPasswordStrength);
    }
  }

  void validateConfirmPassword() {
    debugPrint('confirmPassword.value: ${confirmPassword.value}');
    if (confirmPassword.value.isEmpty) {
      confirmPasswordError.value = 'Confirm password cannot be empty';
    } else if (confirmPassword.value != newPassword.value) {
      confirmPasswordError.value = 'Passwords do not match';
    } else {
      confirmPasswordError.value = '';
    }
  }

  void updatePasswordStrength(String password, RxDouble strength) {
    double newStrength = 0.0;
    if (password.length >= 8) newStrength += 0.3;
    if (RegExp(r'[A-Z]').hasMatch(password)) newStrength += 0.2;
    if (RegExp(r'[a-z]').hasMatch(password)) newStrength += 0.2;
    if (RegExp(r'[0-9]').hasMatch(password)) newStrength += 0.2;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) newStrength += 0.1;
    strength.value = newStrength.clamp(0.0, 1.0); // Ensure strength is between 0 and 1
  }

  void changePassword() {
    if (newPasswordError.value.isEmpty &&
        confirmPasswordError.value.isEmpty) {
      //Get.snackbar('Success', 'Password changed successfully');
    } else {
      Get.snackbar('Error', 'Please fix the errors before proceeding');
    }
  }


  var hasMinLength = false.obs;
  var hasUpperCase = false.obs;
  var hasLowerCase = false.obs;
  var hasSpecialChar = false.obs;
  var hasNumber = false.obs;

  void validatePasswordRules(String value) {
    hasMinLength.value = value.length >= 8;
    hasUpperCase.value = value.contains(RegExp(r'[A-Z]'));
    hasLowerCase.value = value.contains(RegExp(r'[a-z]'));
    hasSpecialChar.value = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    hasNumber.value = value.contains(RegExp(r'[0-9]'));
  }

  final SubmitPasswordUseCase useCase;
  ResetPasswordController(this.useCase);

  var isLoading = false.obs;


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

  Future<void> submitPassword(String password) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage3(stage: "password-setup", email: '$onboard_email',password: password);
      debugPrint('passwordPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        //debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        var jsonResp = response.data;

        final String token = jsonResp['result']["AuthenticationResult"]["AccessToken"];
        final String re_token = jsonResp['result']["AuthenticationResult"]["RefreshToken"];
        final int expiresIn = jsonResp['result']["AuthenticationResult"]["ExpiresIn"];
        final String tokenType = jsonResp['result']["AuthenticationResult"]["TokenType"];

        debugPrint('token: $token');

        await TokenManager.saveToken(
          token: token,
          tokenType: tokenType,
          expiresIn: expiresIn,
        );

        await TokenManager.setRefreshToken(re_token);
        //await CrudManager.clearStage();
        print("Token saved successfully");
        //await CrudManager.saveStage(response.data['stg']);

        //StageNavigator.navigateBasedOnStage(response.data['stg'], comingFrom: 'reset');

        Get.toNamed(Routes.SUCCESS_PAGE, arguments: {
            'coming_from':'reset'
          }
        );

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
