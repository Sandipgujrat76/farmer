import 'package:get/get.dart';

import '../../../../data/utils/crud_manager.dart';

class DashboardController extends GetxController {
  //TODO: Implement DashboardController

  final count = 0.obs;
  final userName =''.obs;
  final userAddress =''.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    final user = await CrudManager.getUser();
    if (user != null) {
      print('userDetails: $user');
      userName.value=user['name'];
      var address1="${user['Address1']}".trim();
      userAddress.value="${address1} ${user['Address2']} ${user['State']}";
      var email= await CrudManager.getEmail();
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  void onTileTap(String name) {
    // handle navigation or action here
    print("Tapped: $name");
    // Use: Get.to(() => SomePage());
  }
}
