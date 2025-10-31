import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/crud_manager.dart';

class MyProfileController extends GetxController {
  var designation = "".obs;
  var profileImage = "".obs;
  final userName=''.obs;
  final userRole=''.obs;
  final agroprenursId=''.obs;
  final agroprenursImage=''.obs;
  final qrValue = "".obs;


  var name = 'Salman Saif'.obs;
  var email = 'saif@domain.com'.obs;
  var username = 'choose a username'.obs;
  var phone = '+88017123456789'.obs;
  var address = ''.obs;
  var accountType = 'Indivisual'.obs;
  var memberSince = '01 June 2017'.obs;
  var aadhar = '1234 1234 1234'.obs;
  var pan = 'BYIPM8765C'.obs;

  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    final user = await CrudManager.getUser();
    if (user != null) {
      print(user);
      name.value=user['name'];
      agroprenursId.value=user['email'];
      agroprenursImage.value=user['picture'];
      profileImage.value=agroprenursImage.value.isNotEmpty?UrlManager.image_accountBase_url+agroprenursImage.value:"https://picsum.photos/seed/picsum/200/300";
      accountType.value=user['group'][0];
      email.value=user['email'];
      phone.value=user['phone'];
      pan.value="${user['pan']}";
      aadhar.value="${user['aadhaar_number']}";
      address.value = [
        user['Locality'],
        (user['Address1'] ?? '').toString().trim().isNotEmpty
            ? user['Address1']
            : user['Address2'],
        user['District'],
        user['State'],
        user['PinCode']
      ].where((e) => e != null && e.toString().trim().isNotEmpty).join(', ');
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  String formatAddress(String? locality,String address, String? city, String? state, String? pin) {
    return [locality,address, city, state, pin]
        .where((part) => part != null && part.trim().isNotEmpty)
        .map((part) => part!.trim())
        .join(', ');
  }
}
