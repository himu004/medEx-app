import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/onboarding3.png"),
        const SizedBox(height: 20),
        const Text(
          "Your Medical Records",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w500,
            color: Color.fromRGBO(33, 39, 42, 1),
          ),
        ),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(33, 39, 42, 1),
            ),
            children: [
              TextSpan(text: 'Are '),
              TextSpan(
                text: 'Always Accessible',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: MColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Find top doctors, book appointments,\nand manage your health, all in one\nplace.",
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
