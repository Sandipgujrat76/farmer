import 'package:farmer_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class StageNavigator {
  static void navigateBasedOnStage(int stage, {required String comingFrom}) {
    switch (stage) {
      case 1:
        Get.toNamed(Routes.ADD_EMAIL, arguments: {'coming_from': comingFrom});
        break;
      case 2:
        Get.toNamed(Routes.RESET_PASSWORD, arguments: {'coming_from': comingFrom});
        break;
      case 3:
        Get.offAllNamed(Routes.LOGIN, arguments: {'coming_from': comingFrom});
        break;
      case 4:
        Get.toNamed(Routes.VERIFY_AADHAR, arguments: {'coming_from': comingFrom});
        break;
      case 5:
        Get.toNamed(Routes.AADHAR_OTP, arguments: {'coming_from': comingFrom});
        break;
      case 6:
        Get.toNamed(Routes.VERIFY_PAN, arguments: {'coming_from': comingFrom});
        break;
      case 7:
        Get.toNamed(Routes.INPUT_PHONENO, arguments: {'coming_from': comingFrom});
        break;
      // case 8:
      //   Get.toNamed(Routes.INPUT_PHONENO, arguments: {'coming_from': comingFrom});
      //   break;
      default:
        Get.offAllNamed(Routes.HOME, arguments: {'coming_from': comingFrom});
        break;
    }
  }
}
