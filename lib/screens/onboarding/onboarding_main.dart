import 'package:flutter/material.dart';
import 'package:medvise/screens/onboarding/widgets/onboarding_page1.dart';
import 'package:medvise/screens/onboarding/widgets/onboarding_page2.dart';
import 'package:medvise/screens/onboarding/widgets/onboarding_page3.dart';
import 'package:medvise/screens/welcome/welcome_screen.dart';
import 'package:medvise/utils/color.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingMainScreen extends StatefulWidget {
  const OnboardingMainScreen({super.key});

  @override
  State<OnboardingMainScreen> createState() => _OnboardingMainScreenState();
}

class _OnboardingMainScreenState extends State<OnboardingMainScreen> {
  final PageController _controller = PageController();

  void _skip() {
    _controller.animateToPage(
      2,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _next() {
    if (_controller.page == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      );
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = const [
      OnboardingPage1(),
      OnboardingPage2(),
      OnboardingPage3(),
    ];

    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      body: Stack(
        children: [
          PageView(controller: _controller, children: pages),
          Positioned(
            top: 40,
            right: 20,
            child: TextButton(
              onPressed: _skip,
              child: const Text(
                'Skip',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
          ),
          Positioned(
            bottom: 260,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _controller,
                count: pages.length,
                effect: const ExpandingDotsEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: MColors.primaryColor,
                  dotColor: Color.fromRGBO(0, 123, 255, 0.3),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: _next,
              style: ElevatedButton.styleFrom(
                backgroundColor: MColors.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Next',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
