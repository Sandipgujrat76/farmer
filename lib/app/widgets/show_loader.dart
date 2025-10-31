import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/utils/color_manager.dart';
import 'animated_logo.dart';

class ShowLoader extends StatelessWidget {
  final RxBool isLoading;

  const ShowLoader({Key? key, required this.isLoading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!isLoading.value) return SizedBox.shrink();
      return Stack(
        children: [
          Container(
            color: ColorManager.grey.withOpacity(0.4),
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: AnimatedLogo(),
          ),
        ],
      );
    });
  }
}