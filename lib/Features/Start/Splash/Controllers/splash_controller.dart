import 'dart:async';

import 'package:contently/Routes/app_routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  // Reactive variable for opacity (0.0 to 1.0)
  final opacity = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    // Start fade-in animation first
    animateFadeIn().then((_) {
      // After fade-in completes, wait 1 second, then fade out and navigate
      Future.delayed(const Duration(seconds: 1), () {
        fadeOutAndNavigate();
      });
    });
  }

  Future<void> animateFadeIn() async {
    // Reset opacity to 0
    opacity.value = 0.0;

    // Use a simple timer-based animation and return a future
    const duration = Duration(seconds: 2);
    const steps = 60; // 60 steps for smooth animation
    final stepDuration = duration ~/ steps;

    final completer = Completer<void>();

    for (var i = 0; i <= steps; i++) {
      Future.delayed(stepDuration * i, () {
        opacity.value = i / steps;
        if (i == steps) {
          completer.complete(); // Signal that fade-in is complete
        }
      });
    }

    return completer.future;
  }

  void fadeOutAndNavigate() {
    // Fade out over 0.5 seconds using a timer-based animation
    const duration = Duration(milliseconds: 800);
    const steps = 60; // 30 steps for smoother, quick fade
    final stepDuration = duration ~/ steps;

    for (var i = 0; i <= steps; i++) {
      Future.delayed(stepDuration * i, () {
        opacity.value = 1.0 - i / steps;
        if (i == steps) {
          // Navigate after fade out completes
          Get.offNamed(AppRoutes.onBoarding);
        }
      });
    }
  }
}
