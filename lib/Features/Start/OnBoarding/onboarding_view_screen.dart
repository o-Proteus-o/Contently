import 'dart:async';

import 'package:contently/Routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingViewScreen extends StatefulWidget {
  const OnBoardingViewScreen({super.key});

  @override
  State<OnBoardingViewScreen> createState() => _OnBoardingViewScreenState();
}

class _OnBoardingViewScreenState extends State<OnBoardingViewScreen> {
  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Create Smarter',
      'subtitle':
          'AI helps you generate educational, fun, or creative content.',
      // 'image': 'assets/images/onboarding1.png',
    },
    {
      'title': 'Focus on Creativity',
      'subtitle': 'Automate the hard parts, so you can focus on your ideas.',
      // 'image': 'assets/images/onboarding2.png',
    },
    {
      'title': 'Grow Your Audience',
      'subtitle': 'Discover insights and improve your content effortlessly.',
      // 'image': 'assets/images/onboarding3.png',
    },
  ];

  int currentIndex = 0;
  bool fadeIn = true;
  bool showButton = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (currentIndex < onboardingData.length - 1) {
        // Fade out
        setState(() => fadeIn = false);

        // Change slide after fade out
        Future.delayed(const Duration(milliseconds: 900), () {
          setState(() {
            currentIndex++;
            fadeIn = true;
          });

          // If it's the last slide → stop timer & show button
          if (currentIndex == onboardingData.length - 1) {
            timer.cancel();
            Future.delayed(const Duration(seconds: 1), () {
              setState(() => showButton = true);
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = onboardingData[currentIndex];

    return Scaffold(
      // backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 800),
              opacity: fadeIn ? 1.0 : 0.0,
              curve: Curves.easeInOut,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Image.asset(item['image']!, height: 260),
                    const SizedBox(height: 50),
                    Text(
                      item['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        // color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item['subtitle']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        // color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (showButton)
              Positioned(
                bottom: 40,
                child: AnimatedOpacity(
                  opacity: showButton ? 1 : 0,
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeInOut,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Colors.black,
                    ),
                    child: InkWell(
                      // borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        Get.offAllNamed(AppRoutes.selection);
                      },
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            // Positioned(
            //   bottom: 40,
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: List.generate(onboardingData.length, (index) {
            //       bool active = index == currentIndex;
            //       return AnimatedContainer(
            //         duration: const Duration(milliseconds: 400),
            //         margin: const EdgeInsets.symmetric(horizontal: 4),
            //         height: 8,
            //         width: active ? 28 : 8,
            //         decoration: BoxDecoration(
            //           color: active ? Colors.white : Colors.grey.shade600,
            //           borderRadius: BorderRadius.circular(4),
            //         ),
            //       );
            //     }),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
