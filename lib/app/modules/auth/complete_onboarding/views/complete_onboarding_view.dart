import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/complete_onboarding_controller.dart';

class CompleteOnboardingView extends GetView<CompleteOnboardingController> {
  const CompleteOnboardingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CompleteOnboardingView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'CompleteOnboardingView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
