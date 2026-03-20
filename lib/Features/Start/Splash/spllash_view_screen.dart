import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Controllers/splash_controller.dart';

class SpllashViewScreen extends StatelessWidget {
  const SpllashViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.put(SplashController());
    return Scaffold(
      body: Obx(
        () => AnimatedOpacity(
          opacity: controller.opacity.value,
          duration: const Duration(milliseconds: 100), // Smooth updates
          child: const Center(
            child: Text(
              "Splash screen",
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
