import 'package:flutter/material.dart';
import 'package:medvise/screens/login/log_in_screen.dart';
import 'package:medvise/utils/color.dart';

class SuccessfulDialog extends StatelessWidget {
  const SuccessfulDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 73),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        width: 340,
        height: 402,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Icon(Icons.check_circle, color: Colors.green, size: 115),
              ),
              const SizedBox(height: 24),
              const Text(
                "Successful!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: MColors.primaryTextColor,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Your password has been changed",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: MColors.lightTextColor),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LogInScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Go to Log In",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
