import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../data/utils/crud_manager.dart';

class LanguageController extends GetxController {
  var selectedLanguage = "Choose language".tr.obs;
  final stageValue=0.obs;
  final languages = ['English', 'हिन्दी', 'বাংলা'];

  final languageLocales = {
    'English': Locale('en', 'US'),
    'हिन्दी': Locale('hi', 'IN'),
    'বাংলা': Locale('bn', 'BD'),
  };

  Future<void> updateLanguage(String language) async {
    selectedLanguage.value = language;
    var locale = languageLocales[language];
    print("Selected: $language → $locale"); // 🐞 DEBUG
    if (locale != null) {
      Get.updateLocale(locale);
      await CrudManager.saveLanguage(language);
    }
  }

  Future<void> loadSavedLanguage() async {
    //final prefs = await SharedPreferences.getInstance();
    String? lang = await CrudManager.getLanguage();

    if (lang != null && languageLocales.containsKey(lang)) {
      selectedLanguage.value = lang;
      Get.updateLocale(languageLocales[lang]!);
    }
  }

  @override
  void onInit() {
    selectedLanguage.value = 'Choose language'.tr;
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    //await CrudManager.clearData();
    var stg = await CrudManager.getStage();
    if (stg != null) {
      stageValue.value = stg;
    } else {
      print('Stage is null');
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

}
