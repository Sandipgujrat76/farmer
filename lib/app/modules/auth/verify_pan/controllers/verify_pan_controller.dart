import 'package:farmer_app/app/domain/entities/onboarding/stage7_request_model.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage7_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/api_response_wrapper.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class VerifyPanController extends GetxController {
  //TODO: Implement VerifyPanController

  //TODO: Implement VerifyPanController

  String email = '';
  var panController = TextEditingController();
  var isPanValid = false.obs;
  final onboardingEmail=''.obs;

  void validatePan(String value) {
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    isPanValid.value = panRegex.hasMatch(value.toUpperCase());
  }

  RxBool isLoading = false.obs;

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  final SubmitPAN useCase;
  VerifyPanController(this.useCase);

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

  Future<void> submitPan(String pan,bool isRoute) async {
    isLoading.value = true;
    var onboard_email= await CrudManager.getEmail();
    try {
      final request = OnboardingRequestStage7(stage: "pan-verfy", email: '$onboard_email',panNumber: pan);
      debugPrint('passwordPayLoad: ${request}');
      final ApiResponse response = await useCase.execute(request);

      if (response.isSuccess) {
        debugPrint("Success: ${response.data}");
        debugPrint("Stage: ${response.data['stg']}");
        isLoading.value=false;
        await CrudManager.saveStage(response.data['stg']);
        if(isRoute){
          Get.toNamed(Routes.INPUT_PHONENO, arguments:
          {
            'coming_from':'pan_page',
            'aadharNumber':pan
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
