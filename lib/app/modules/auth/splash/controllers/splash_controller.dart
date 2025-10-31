// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../data/utils/assets_manager.dart';
//
//
// class SplashController extends GetxController {
//   var currentIndex = 0.obs;
//   var userName=''.obs;
//   var userToken=''.obs;
//   final validToken=false.obs;
//
//   void updateIndex(int index) {
//     currentIndex.value = index;
//   }
//
//   void skip() {
//     Get.offAllNamed('/auth_services'); // Navigate to home screen
//   }
//
//   final List<String> splashImages = [
//     'assets/images/splash.jpg',
//     'assets/images/splash.jpg',
//     'assets/images/splash.jpg',
//   ];
//
//   final List<String> logos = [
//     'assets/logo1.png',
//     'assets/logo2.png',
//     'assets/logo3.png',
//   ];
//
//   final pageController = PageController();
//   final RxInt currentPage = 0.obs;
//   final RxList<double> progressList = [0.0, 0.0, 0.0].obs;
//
//   Timer? _pageTimer;
//   Timer? _progressTimer;
//
//   final totalPages = 3;
//
//
//   final List<String> imagePaths = [
//     AssetsManager.splash1,
//     AssetsManager.splash2,
//     AssetsManager.splash3
//   ].obs;
//
//   final List<String> heading = [
//     "Business Setup Support",
//     "Entrepreneurship Training",
//     "Financial Assistance"
//   ];
//
//   final List<String> texts = [
//     "Whether it’s a UDYAM registration,  warehousing, or logistics, we connect you to resources that make your journey smooth and profitable.",
//     "We’ll guide you from setup to global expansion, helping you learn the skills to grow your agricultural trade business in just 2 months.",
//     "We’ll help you secure pre-shipment funding. With this, you can procure the crop from farmers and sell it globally."
//   ].obs;
//
//   Timer? timer;
//
//   @override
//   void onInit() {
//     super.onInit();
//     //startAutoSlide();
//   }
//
//   @override
//   Future<void> onReady() async {
//     // TODO: implement onReady
//     super.onReady();
//     // final user = await CrudManager.getUser();
//     // final token = await TokenManager.getToken();
//     // if (user != null) {
//     //   print(user['name']);
//     //   userName.value=user['name'];
//     // }
//     // if (token != null) {
//     //   userToken.value='$token';
//     //   final refreshed = await ApiService.refreshAccessToken();
//     //   if (refreshed) {
//     //     validToken.value=true;
//     //   } else {
//     //     validToken.value=false;
//     //     return null;
//     //   }
//     // }
//
//     _startProgress();
//
//   }
//
//   void _startProgress() {
//     _resetProgress();
//     _progressTimer?.cancel();
//
//     _progressTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
//       final index = currentPage.value;
//       if (progressList[index] < 1.0) {
//         progressList[index] += 0.01;
//         progressList.refresh();
//       } else {
//         timer.cancel();
//         _goToNextPage();
//       }
//     });
//   }
//
//   void _resetProgress() {
//     for (int i = 0; i < totalPages; i++) {
//       if (i < currentPage.value) {
//         progressList[i] = 1.0;
//       } else if (i == currentPage.value) {
//         progressList[i] = 0.0;
//       } else {
//         progressList[i] = 0.0;
//       }
//     }
//     progressList.refresh();
//   }
//
//   void _goToNextPage() {
//     if (currentPage.value < totalPages - 1) {
//       currentPage.value++;
//     } else {
//       currentPage.value = 0; // Loop back to first page
//     }
//
//     pageController.animateToPage(
//       currentPage.value,
//       duration: const Duration(milliseconds: 500),
//       curve: Curves.easeInOut,
//     );
//
//     _startProgress(); // Restart progress for the new page
//   }
//
//
//   void onPageChanged(int index) {
//     currentPage.value = index;
//     _startProgress(); // Restart progress if user swipes manually
//   }
//
//   @override
//   void onClose() {
//     timer?.cancel();
//     pageController.dispose();
//     super.onClose();
//   }
//
//   void startAutoSlide() {
//     timer?.cancel();
//     timer = Timer.periodic(const Duration(seconds: 12), (timer) {
//       if (currentPage.value < totalPages - 1) {
//         currentPage.value++;
//         pageController.animateToPage(
//             currentPage.value,
//             duration: const Duration(milliseconds: 1200),
//             curve: Curves.easeInOut);
//       }
//       else {
//         timer?.cancel();
//       }
//     });
//   }
//
//
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/utils/token_manager.dart';
import '../../../../domain/services/auth_services/api_service.dart';

class SplashController extends GetxController {
  var currentIndex = 0.obs;
  var userName = ''.obs;
  var userToken = ''.obs;
  var userStage = ''.obs;
  var userLanguage = ''.obs;
  final validToken = false.obs;

  final List<String> splashImages = [
    'assets/images/splash.jpg',
    'assets/images/splash.jpg',
    'assets/images/splash.jpg',
  ];

  final List<String> imagePaths = [
    AssetsManager.splash1,
    AssetsManager.splash2,
    AssetsManager.splash3
  ].obs;

  final List<String> logos = [
    'assets/logo1.png',
    'assets/logo2.png',
    'assets/logo3.png',
  ];

  final List<String> heading = [
    "Empowering Farmers with Smart Technology",
    "Digitizing Traditional Farming Practices",
    "Smart Input Management with Precision Farming"
  ];

  final List<String> texts = [
    "Harnessing mobile solutions for real-time decision making and agricultural efficiency.",
    "Blending heritage with innovation through agri-tech platforms for better crop management.",
    "Using data-driven tools to optimize fertilizer application and resource use."
  ].obs;

  final PageController pageController = PageController(initialPage: 0);
  final RxInt currentPage = 0.obs;
  final RxList<double> progressList = [0.0, 0.0, 0.0].obs;
  final totalPages = 3;

  Timer? _pageTimer;
  Timer? _progressTimer;
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    // startAutoSlide();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    //await CrudManager.clearData();
    final user = await CrudManager.getUser();
    final language = await CrudManager.getLanguage();
    final ustage = await CrudManager.getStage();
    final token = await TokenManager.getToken();
    if (language != null) {
      userLanguage.value='$language';
    }
    if (ustage != null) {
      userStage.value='$ustage';
    }
    if (token != null) {
      userToken.value='$token';
      final refreshed = await ApiService.refreshAccessToken();
      if (refreshed) {
        validToken.value=true;
      } else {
        validToken.value=false;
        return null;
      }
    }
    _startProgress();

    //checkPalindrome('sam');
    //revers('sam');
    //countDuplicate('samdsaddxcd');
    reverseWords('My name is Jahir');
  }

  void _startProgress() {
    _resetProgress();
    _progressTimer?.cancel();

    _progressTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      final index = currentPage.value;
      if (progressList[index] < 1.0) {
        progressList[index] += 0.01;
        progressList.refresh();
      } else {
        timer.cancel();
        _goToNextPage();
      }
    });
  }

  void _resetProgress() {
    for (int i = 0; i < totalPages; i++) {
      if (i < currentPage.value) {
        progressList[i] = 1.0;
      } else if (i == currentPage.value) {
        progressList[i] = 0.0;
      } else {
        progressList[i] = 0.0;
      }
    }
    progressList.refresh();
  }

  void _goToNextPage() {
    if (!pageController.hasClients) return;

    if (currentPage.value < totalPages - 1) {
      currentPage.value++;
    } else {
      currentPage.value = 0;
    }

    pageController.animateToPage(
      currentPage.value,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );

    _startProgress();
  }

  void onPageChanged(int index) {
    currentPage.value = index;
    _startProgress();
  }

  @override
  void onClose() {
    _pageTimer?.cancel();
    _progressTimer?.cancel();
    timer?.cancel();
    pageController.dispose();
    super.onClose();
  }

  void startAutoSlide() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 12), (timer) {
      if (!pageController.hasClients) return;

      if (currentPage.value < totalPages - 1) {
        currentPage.value++;
        pageController.animateToPage(
          currentPage.value,
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeInOut,
        );
      } else {
        timer.cancel();
      }
    });
  }

  void updateIndex(int index) {
    currentIndex.value = index;
  }

  void skip() {
    Get.offAllNamed('/auth_services');
  }

  String revers(String str) {
    var result = '';
    for (int i = str.length - 1; i >= 1; i--) {
      result += str[i];
    }

    return result;
  }

  Map<String, int> countDuplicate(String str) {
    Map<String, int> freq = {};

    for (var char in str.split('')) {
      freq[char] = (freq[char] ?? 0) + 1;
    }
    return freq;
  }

  String reverseWords(String stats) {
    print('rev');
    var result = stats.split(' ').reversed.join(' ');
    print(result);
    return result;
  }

}
