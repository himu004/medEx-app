import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/onboarding2.png"),
        const SizedBox(height: 20),
        const Text(
          "Consult Your Doctor",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w500,
            color: Color.fromRGBO(33, 39, 42, 1),
          ),
        ),
        const Text(
          "Anytime, Anywhere!",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w500,
            color: MColors.primaryColor,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Choose between in-person visits or\nsecure video consultations from the\ncomfort of your home.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w300,
            color: Color.fromRGBO(81, 81, 81, 1),
          ),
        ),
      ],
    );
  }
}
