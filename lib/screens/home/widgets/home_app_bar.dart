import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Profile and greeting
        Row(
          children: [
            // Avatar
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage("assets/profile_pic.png"),
            ),
            const SizedBox(width: 12),
            // Greeting text
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello!",
                  style: TextStyle(
                    fontSize: 10,
                    color: MColors.lightTextColor,
                  ),
                ),
                Text(
                  "Stephanie",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: MColors.primaryTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),

        // Notification icon with red dot
        Stack(
          children: [
            Icon(Icons.notifications_none, size: 28),
            Positioned(
              right: 0,
              top: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
