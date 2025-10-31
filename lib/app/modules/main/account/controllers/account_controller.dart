import 'dart:convert';
import 'dart:io';

import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/token_manager.dart';
import '../../../../domain/entities/main_entity/faq_entity.dart';
import '../../../../domain/entities/main_entity/query_request_model.dart';
import '../../../../domain/services/account_services/query_service.dart';
import '../../../../domain/services/auth_services/api_service.dart';
import '../../../../domain/usecases/account_usecases/contact_us_request.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_snacbar.dart';
import '../../../../widgets/show_bottomsheet.dart';

class AccountController extends GetxController {
  var designation = "".obs;
  var profileImage = "".obs;
  final userName=''.obs;
  final userRole=''.obs;
  final agroprenursId=''.obs;
  final agroprenursImage=''.obs;
  final qrValue = "".obs;

  // final  _picker = ImagePicker();
  //
  // Future<void> pickImage(ImageSource source) async {
  //   try {
  //     final XFile? image = await _picker.pickImage(
  //       source: source,
  //       imageQuality: 70, // Reduce image quality for smaller size
  //       maxWidth: 800,   // Limit width
  //     ).onError((error, stackTrace) {
  //       Get.snackbar('Error', 'Image picker error: $error');
  //       return null;
  //     });
  //
  //     if (image != null) {
  //       profileImage.value = image.path;
  //       // await uploadImage(File(image.path));
  //     }
  //   } on PlatformException catch (e) {
  //     showLoginErrorBottomSheet(503, 'Failed to pick image: ${e.message}');
  //   } catch (e) {
  //     showLoginErrorBottomSheet(503, 'Failed to pick image: ${e.toString()}');
  //   }
  // }

  Future<void> uploadImage(File imageFile) async {
    // Implement your image upload logic here
    // Example:
    // var response = await ApiService.uploadProfileImage(imageFile);
    // if (response.success) {
    //   profileImage.value = response.imageUrl;
    // }
  }

  RxString selectedLanguage = ''.obs;

  final languages = ['English', 'हिन्दी', 'বাংলা'];

  final languageLocales = {
    'English': Locale('en', 'US'),
    'हिन्दी': Locale('hi', 'IN'),
    'বাংলা': Locale('bn', 'BD'),
  };

  final faqs = <FaqModel>[
    FaqModel(
      question: "Who can join the AgroPreneurs program?",
      answer: "Women entrepreneurs engaged in agricultural activities, including farming, agribusiness, value addition, and agri-tech solutions, are encouraged to apply.",
    ),
    FaqModel(
      question: "Is there a cost to join the program?",
      answer: "No, the program is free for women agricultural entrepreneurs. However, some specialized services or advanced training sessions may have associated costs, which will be communicated in advance.",
    ),
    FaqModel(
      question: "Can male entrepreneurs join the AgroPreneurs program?",
      answer: "While the program primarily focuses on empowering women agricultural entrepreneurs, male entrepreneurs collaborating with women-led businesses or working towards gender-inclusive agricultural development may also be considered.",
    ),
    FaqModel(
      question: "What kind of financial support will I get?",
      answer: "AgroPreneurs may receive financial assistance in the form of microfinance, grants, or investment opportunities facilitated through AMTPL’s network of financial institutions and funding partners. Additionally, guidance on loan applications and financial planning will be provided.",
    ),
    FaqModel(
      question: "What kind of training will I get?",
      answer: "Participants will receive training in areas such as sustainable farming practices, agri-business management, financial literacy, digital marketing, and value addition. Hands-on workshops and mentorship sessions with industry experts will also be available.",
    ),
    FaqModel(
      question: "What kind of support will I get to set up my business?",
      answer: "AMTPL provides end-to-end business support, including business model development, regulatory compliance guidance, access to suppliers, branding, and go-to-market strategies to help AgroPreneurs establish and scale their businesses effectively.",
    ),
    FaqModel(
      question: "How will I find the buyers?",
      answer: "Through AMTPL’s extensive market linkage platform, AgroPreneurs will be connected to domestic and international buyers. Additionally, support will be provided in networking with wholesalers, retailers, and institutional buyers to ensure steady demand for their products.",
    ),
  ].obs;

  RxInt expandedIndex = (-1).obs;

  void toggle(int index) {
    if (expandedIndex.value == index) {
      // Collapse: set to -1 and force refresh
      expandedIndex.value = -1;
      expandedIndex.refresh(); // 🔥 force rebuild
    } else {
      expandedIndex.value = index;
    }
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController queryController = TextEditingController();

  final name = ''.obs;
  final email = ''.obs;
  final query = ''.obs;

  final nameError = RxnString();
  final emailError = RxnString();
  final queryError = RxnString();
  final isLoading = false.obs;

  // void validateAndSubmit() {
  //   name.value=nameController.text;
  //   email.value=emailController.text;
  //   nameError.value = name.value.trim().isEmpty ? 'Name is required' : null;
  //   emailError.value = !GetUtils.isEmail(email.value.trim()) ? 'Invalid email' : null;
  //   queryError.value = query.value.trim().isEmpty
  //       ? 'Query is required'
  //       : query.value.length > 500
  //       ? 'Query can’t exceed 500 characters'
  //       : null;
  //
  //   if (nameError.value == null && emailError.value == null && queryError.value == null) {
  //     // Proceed to submit
  //     Get.back();
  //     Get.snackbar('Success', 'Query submitted!');
  //   }
  // }


  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    final user = await CrudManager.getUser();
    final lang = await CrudManager.getLanguage();
    selectedLanguage.value='$lang';
    final userEmail = await CrudManager.getEmail();
    if (user != null) {
      print('userDetails: $user');
      userName.value=user['name'];
      designation.value=user['email'];
      agroprenursImage.value=user['picture'];
      profileImage.value=agroprenursImage.value.isNotEmpty?UrlManager.image_accountBase_url+agroprenursImage.value:"https://picsum.photos/seed/picsum/200/300";
      var address1="${user['Address1']}".trim();
      nameController.text='${userName.value.capitalize}';
      emailController.text='${user['email']}';
    }
  }

  final useCase = SendContactMailUseCase(ContactMailService());

  void validateAndSubmit() async {
    name.value=nameController.text;
    email.value=emailController.text;
    nameError.value = name.value.trim().isEmpty ? 'Name is required' : null;
    emailError.value = !GetUtils.isEmail(email.value.trim()) ? 'Invalid email' : null;
    queryError.value = query.value.trim().isEmpty
        ? 'Query is required'
        : query.value.length > 500
        ? 'Query can’t exceed 500 characters'
        : null;

    if (nameError.value == null && emailError.value == null && queryError.value == null) {
      isLoading.value = true;

      final request = ContactMailRequest(
        email: email.value.trim(),
        name: name.value.trim(),
        sendToEmail: UrlManager.sendContactMailAddress,
        enquiry: query.value.trim(),
      );

      print('contactPayLoad: $request');

      final success = await useCase.execute(request);
      isLoading.value = false;

      if (success) {
        Get.back();
        CustomSnackbar.showSuccess('Success', 'Query submitted successfully');
      } else {
        CustomSnackbar.showError('Error', 'Failed to submit query');
      }
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> logOut() async {
    await TokenManager.clearToken();
    await CrudManager.clearData();
    Get.offAllNamed(Routes.LOGIN);
  }

  void updateQr(String newValue) {
    qrValue.value = newValue;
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
          'PinCode': data['PinCode'] ?? '',
          'aadhaar_number': data['aadhaar_number'] ?? '',
          'pan': data['pan'] ?? '',
          'Locality': data['Locality'] ?? '',
          'Address1': data['Address1'] ?? '',
          'District': data['District'] ?? '',
          'SubDistrict': data['SubDistrict'] ?? '',
          'State': data['State'] ?? '',
          //'PinCode': data['PinCode'] ?? '',
          //'DateOfBirth': data['DateOfBirth'] ?? '',
          //'aadhaar_number': data['aadhaar_number'] ?? '',
          //'pan': data['pan'] ?? '',
        });


        final user = await CrudManager.getUser();
        if (user != null) {
          print('userDetails: $user');
          userName.value=user['name'];
          var email= await CrudManager.getEmail();
          designation.value=user['email'];
          agroprenursImage.value=user['picture'];
          profileImage.value=agroprenursImage.value.isNotEmpty?UrlManager.image_accountBase_url+agroprenursImage.value:"https://picsum.photos/seed/picsum/200/300";
          nameController.text='${userName.value.capitalize}';
          emailController.text='$email';
        }
      } else {
        debugPrint('userData: Not Found1');
        CustomSnackbar.showError("Error", "Failed to load userData: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint('userData: Not Found2');
      CustomSnackbar.showError("Exception", "Something went wrong: $e");
    }
  }

  Future<void> updateLanguage(String language) async {
    selectedLanguage.value = language;
    var locale = languageLocales[language];
    print("Selected: $language → $locale"); // 🐞 DEBUG
    if (locale != null) {
      Get.updateLocale(locale);
      await CrudManager.saveLanguage(language);
    }
  }

}