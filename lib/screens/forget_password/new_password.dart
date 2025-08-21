import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/common/widgets/uni_button.dart';
import 'package:medvise/screens/forget_password/successful_dialog.dart';
import 'package:medvise/screens/signup/widgets/custom_textfield.dart';
import 'package:medvise/utils/color.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: "New password"),
      body: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, top: 100),
        child: Column(
          children: [
            CustomTextField(
              label: "Enter New Password",
              hintText: "8 characters at least",
              suffixIcon: Icon(
                Icons.remove_red_eye_outlined,
                color: MColors.textFieldTextColor,
              ),
            ),
            SizedBox(height: 20),
            CustomTextField(
              label: "Confirm Password",
              hintText: "Confirm your password",
              suffixIcon: Icon(
                Icons.remove_red_eye_outlined,
                color: MColors.textFieldTextColor,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 50,
              child: UniButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => const SuccessfulDialog(),
                  );
                },
                buttonText: "Submit",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
