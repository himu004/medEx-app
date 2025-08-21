import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: MColors.primaryTextColor,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            "View All",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: MColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
