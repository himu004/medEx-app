import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/doctor_card.dart';
import 'package:medvise/common/widgets/doctor_specializations.dart';
import 'package:medvise/common/widgets/search_bar.dart';
import 'package:medvise/screens/Home/widgets/appointment_card.dart';
import 'package:medvise/screens/Home/widgets/home_app_bar.dart';
import 'package:medvise/screens/Home/widgets/section_header.dart';
import 'package:medvise/utils/color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // App bar
              const HomeAppBar(),
              const SizedBox(height: 16),
              const SearchBarWidget(),
              const SizedBox(height: 24),
              const SectionHeader(title: 'Upcoming Appointments'),
              const SizedBox(height: 12),

              // FIXED: Appointment Carousel
              SizedBox(
                height: 225, // Adjust height as needed
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: AppointmentCard(
                        name: 'Dr. Liam Slater',
                        specialty: 'Dermatologist',
                        date: 'Tue 18 Mar, 2025',
                        time: '11:30 AM',
                        image: 'assets/doctor1.png',
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: AppointmentCard(
                        name: 'Dr. Sabrina Williams',
                        specialty: 'Oncologist',
                        date: 'Sat 22 Mar, 2025',
                        time: '11:30 AM',
                        image: 'assets/doctor2.png',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const SectionHeader(title: 'Popular Doctors'),
              const SizedBox(height: 12),
              const DoctorSpecializationButtons(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    "237 ",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: MColors.primaryTextColor,
                    ),
                  ),
                  Text(
                    "doctors are available right now",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: MColors.lightTextColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.65,
                children: const [
                  DoctorCard(
                    imageUrl: 'assets/doctor2.png',
                    doctorName: 'Dr.Christopher Murphey',
                    specialization: 'Cardiologist',
                    rating: 4.7,
                    reviewCount: 105,
                  ),
                  DoctorCard(
                    imageUrl: 'assets/doctor1.png',
                    doctorName: 'Dr. Liam Slater',
                    specialization: 'Cardiologist',
                    rating: 4.7,
                    reviewCount: 129,
                  ),
                  DoctorCard(
                    imageUrl: 'assets/doctor3.png',
                    doctorName: 'Dr. Sara Tylor',
                    specialization: 'Neurologist',
                    rating: 4.7,
                    reviewCount: 112,
                  ),
                  DoctorCard(
                    imageUrl: 'assets/doctor1.png',
                    doctorName: 'Dr. Emily White',
                    specialization: 'Pediatrician',
                    rating: 4.9,
                    reviewCount: 98,
                  ),
                  DoctorCard(
                    imageUrl: 'assets/doctor2.png',
                    doctorName: 'Dr. David Lee',
                    specialization: 'Dermatologist',
                    rating: 4.5,
                    reviewCount: 85,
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
