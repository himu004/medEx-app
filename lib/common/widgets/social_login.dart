import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({
    super.key,
    required this.orLogInText,
    required this.orSignInText,
    required this.onPressed,
  });
  final String orLogInText;
  final String orSignInText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            children: [
              Expanded(child: Divider(color: Color(0xFFCCCCCC))),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  'or continue with',
                  style: TextStyle(color: Color(0xFFCCCCCC)),
                ),
              ),
              Expanded(child: Divider(color: Color(0xFFCCCCCC))),
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google  Button
            InkWell(
              onTap: () {},
              child: Image.asset("assets/google.png", width: 20, height: 20),
            ),
            SizedBox(width: 20),
            // Facebook  Button
            InkWell(
              onTap: () {},
              child: Image.asset("assets/facebook.png", width: 20, height: 20),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              orLogInText,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: MColors.lightTextColor,
              ),
            ),
            InkWell(
              onTap: onPressed,
              child: Text(
                orSignInText,
                style: TextStyle(
                  color: Color(0xFF363939),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
