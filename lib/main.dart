import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import 'app/data/utils/app_translation.dart';
import 'app/data/utils/connectivity_plus.dart';
import 'app/modules/auth/language/controllers/language_controller.dart';
import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  Get.put(ConnectivityController());
  final languageController = LanguageController();
  await languageController.loadSavedLanguage();

  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: languageController.languageLocales[languageController.selectedLanguage.value] ?? Locale('en', 'US'),
      //locale: Locale('en', 'US'),
      fallbackLocale: Locale('en', 'US'),
    ),
  );
}
