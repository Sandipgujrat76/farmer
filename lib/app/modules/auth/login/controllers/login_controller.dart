import 'dart:convert';

import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/utils/crud_manager.dart' show CrudManager;
import '../../../../data/utils/stage_navigator.dart';
import '../../../../domain/services/auth_services/api_service.dart';
import '../../../../domain/usecases/auth_usecases/login_usecase.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';

class LoginController extends GetxController {
  final passwordController= TextEditingController();
  final emailController= TextEditingController();

  var loginUseCase=Get.find<LoginUseCase>();

  LoginController(this.loginUseCase);
  var password = ''.obs;

  // void auth_services() async {
  //   final success = await loginUseCase.execute(email, password);
  //   if (success) {
  //     Get.snackbar('Success', 'Logged in successfully');
  //     // Navigate to the next screen
  //   } else {
  //     Get.snackbar('Error', 'Invalid email or password');
  //   }
  // }


  var obscurePassword = true.obs;
  bool get isFormValid => email.isNotEmpty && password.isNotEmpty;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  var isLoading = false.obs;
  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }

  var email = ''.obs;
  var emailError = ''.obs;

  void validateEmail(String value) {
    email.value = value;
    if (!GetUtils.isEmail(value)) {
      emailError.value = 'Please enter a valid email';
    } else {
      emailError.value = '';
    }
  }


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

  void login() async {
    showLoader();
    try{
      // var savedEmail= await CrudManager.getEmail();
      // debugPrint('emailValue: ${savedEmail}');
      debugPrint('Password: ${passwordController.text}');
      final success = await loginUseCase.execute('${email.value}', '${passwordController.text}');
      if (success) {
        await fetchCUserDetails('${email.value}');
      }
    }catch(e){
      debugPrint('loginCatchError: $e');
    }finally{
      hideLoader();
    }

  }

  Future<void> fetchCUserDetails(String email) async {
    try {
      final response = await ApiService.getWithBody(
        "${UrlManager.getUserInfo}",
        {
          "email": email,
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
          'PinCode': data['PinCode'] ?? '',
          'Address1': data['Address1'] ?? '',
          'Address2': data['Address2'] ?? '',
          'District': data['District'] ?? '',
          'SubDistrict': data['SubDistrict'] ?? '',
          'State': data['State'] ?? '',
          'aadhaar_number': data['aadhaar_number'] ?? '',
          'pan': data['pan'] ?? '',
        });

        CustomSnackbar.showSuccess(
          "Success",
          "Logged in successfully!",
        );
        var stage= await CrudManager.getStage();
        if(stage==3){
          //Get.offAllNamed(Routes.SCAN_QR);
          Get.offAllNamed(Routes.SCAN_QR);
        }else{
          StageNavigator.navigateBasedOnStage(
              stage!, comingFrom: 'user_email');
        }
        //Get.offAllNamed('/home');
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
