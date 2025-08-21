import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/onboarding1.png"),
        const SizedBox(height: 20),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
            children: [
              TextSpan(text: 'Seamless '),
              TextSpan(
                text: 'Healthcare',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: MColors.primaryColor,
                ),
              ),
              TextSpan(text: '\nat Your Fingertips'),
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
