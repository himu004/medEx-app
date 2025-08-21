import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/common/widgets/uni_button.dart';
import 'package:medvise/screens/forget_password/new_password.dart';
import 'package:medvise/utils/color.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  @override
  Widget build(BuildContext context) {
    // Define the default PinTheme
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 20,
        color: MColors.textFieldTextColor, // Change text color here
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: MColors.textFieldTextColor,
        ), // Change border color
        borderRadius: BorderRadius.circular(16),
      ),
    );

    // Define the focused PinTheme
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: MColors.primaryColor,
      ), // Change focused border color
    );

    // Define the submitted PinTheme
    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: MColors.primaryColor.withOpacity(
          0.2,
        ), // Change submitted field color
        border: Border.all(color: Colors.transparent),
      ),
    );

    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: "Verification"),
      body: Center(
        child: Column(
          children: [
            Image.asset("assets/Verification.png", height: 290, width: 290),
            SizedBox(height: 30),
            Pinput(
              length: 4,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: focusedPinTheme,
              submittedPinTheme: submittedPinTheme,
              onCompleted: (pin) {
                // Handle the completed pin
              },
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: UniButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewPasswordScreen(),
                    ),
                  );
                },
                buttonText: "Verify",
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don’t receive a code? ",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: MColors.lightTextColor,
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: Text(
                    "Resend",
                    style: TextStyle(
                      fontSize: 16,
                      color: MColors.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
