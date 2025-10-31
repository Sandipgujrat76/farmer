import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/stat_controller.dart';

class StatView extends GetView<StatController> {
  const StatView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          'StatView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
