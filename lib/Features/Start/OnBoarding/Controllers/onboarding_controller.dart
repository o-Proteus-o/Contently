import 'dart:async';

import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  // Reactive variables
  final currentPage = 0.obs;
  final showPage = true.obs; // Controls fade animation
  Timer? _autoSwipeTimer;

  final List<Map<String, dynamic>> onboardingData = [
    {
      'title': 'Welcome to Contently',
      'description': 'AI-powered content creation for all creators',
      'image': 'assets/images/onboarding1.png',
    },
    {
      'title': 'Create Amazing Content',
      'description': 'Generate, edit, and optimize content with AI assistance',
      'image': 'assets/images/onboarding2.png',
    },
    {
      'title': 'Get Started',
      'description': 'Join thousands of creators using our platform',
      'image': 'assets/images/onboarding3.png',
    },
  ];

  @override
  void onInit() {
    super.onInit();
    startAutoSwipe();
  }

  void startAutoSwipe() {
    // Auto swipe every 2 seconds with fade effect
    _autoSwipeTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (currentPage.value < onboardingData.length - 1) {
        animateToNextPage();
      } else {
        // Stop timer on last page
        timer.cancel();
      }
    });
  }

  void animateToNextPage() {
    // Fade out current page
    showPage.value = false;

    // After fade out, change page and fade in
    Future.delayed(const Duration(seconds: 2), () {
      if (currentPage.value < onboardingData.length - 1) {
        currentPage.value++;
        showPage.value = true; // Fade in new page
      } else {
        navigateToLogin();
      }
    });
  }

  void animateToPreviousPage() {
    // Fade out current page
    showPage.value = false;

    // After fade out, change page and fade in
    Future.delayed(const Duration(seconds: 2), () {
      if (currentPage.value > 0) {
        currentPage.value--;
        showPage.value = true; // Fade in new page
      }
    });
  }

  void navigateToLogin() {
    _autoSwipeTimer?.cancel();
    // Get.offNamed(AppRoutes.login);
  }

  bool get isLastPage => currentPage.value == onboardingData.length - 1;
  bool get isFirstPage => currentPage.value == 0;

  @override
  void onClose() {
    _autoSwipeTimer?.cancel();
    super.onClose();
  }
}
