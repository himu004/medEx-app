import 'package:flutter/material.dart';
import 'package:medvise/screens/Home/home_screen.dart';
import 'package:medvise/screens/appointments/appointment.dart';
import 'package:medvise/screens/find_doctor/find_doctor.dart';
import 'package:medvise/screens/messages/messages_screen.dart';
import 'package:medvise/screens/my_profile/my_profile.dart';
import 'package:medvise/utils/color.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  // A list of widgets to display for each tab
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    AppointmentScreen(),
    FindDoctorScreen(),
    MessagesScreen(),
    MyProfileScreen(),
  ];

  // Function to handle tab taps
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/home.png',
              width: 24,
              height: 24,
              color: _selectedIndex == 0
                  ? MColors.primaryColor
                  : MColors.lightTextColor,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/calendars.png',
              width: 24,
              height: 24,
              color: _selectedIndex == 1
                  ? MColors.primaryColor
                  : MColors.lightTextColor,
            ),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/doctor.png',
              width: 24,
              height: 24,
              color: _selectedIndex == 2
                  ? MColors.primaryColor
                  : MColors.lightTextColor,
            ),
            label: 'Doctor',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/message.png",
              height: 24,
              width: 24,
              color: _selectedIndex == 3
                  ? MColors.primaryColor
                  : MColors.lightTextColor,
            ),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/profile.png',
              width: 24,
              height: 24,
              color: _selectedIndex == 4
                  ? MColors.primaryColor
                  : MColors.lightTextColor,
            ),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: MColors.primaryColor,
        unselectedItemColor: MColors.lightTextColor,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
