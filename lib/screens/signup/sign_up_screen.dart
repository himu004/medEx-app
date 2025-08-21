import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/common/widgets/social_login.dart';
import 'package:medvise/screens/login/log_in_screen.dart';
import 'package:medvise/screens/signup/widgets/custom_textfield.dart';
import 'package:medvise/utils/color.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool agree = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: 'Registration'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // name
              Row(
                children: const [
                  Expanded(
                    child: CustomTextField(
                      label: "First Name",
                      hintText: "John",
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextField(label: "Last Name", hintText: "Doe"),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // field
              Column(
                children: [
                  CustomTextField(
                    label: "Date of Birth ",
                    hintText: "DD/MM/YY",
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_sharp,
                      color: MColors.textFieldColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    label: "Email Address",
                    hintText: "Enter your email",
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    label: "Enter Password",
                    hintText: "8 characters at least",
                    isPassword: true,
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: MColors.textFieldColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    label: "Confirm Password",
                    hintText: "Retype your password",
                    isPassword: true,
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: MColors.textFieldColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // checkbox section
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: agree,
                          onChanged: (value) {
                            setState(() {
                              agree = value!;
                            });
                          },
                        ),
                        const Text.rich(
                          TextSpan(
                            text: "I agree with the ",
                            children: [
                              TextSpan(
                                text: "terms and conditions",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LogInScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MColors.primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Register',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SocialLogin(
                    orLogInText: 'Already a user?  ',
                    orSignInText: 'Log In',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LogInScreen()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
