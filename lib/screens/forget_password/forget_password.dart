import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/common/widgets/social_login.dart';
import 'package:medvise/common/widgets/uni_button.dart';
import 'package:medvise/screens/forget_password/verification.dart';
import 'package:medvise/screens/signup/sign_up_screen.dart';
import 'package:medvise/screens/signup/widgets/custom_textfield.dart';
import 'package:medvise/utils/color.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: "Forgot password"),
      body: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, top: 100),
        child: Column(
          children: [
            CustomTextField(label: "Email", hintText: "Enter your email"),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: UniButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VerificationScreen(),
                    ),
                  );
                },
                buttonText: 'Send',
              ),
            ),
            SizedBox(height: 100),
            SocialLogin(
              orLogInText: 'Don’t have an account? ',
              orSignInText: 'Sign Up',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
