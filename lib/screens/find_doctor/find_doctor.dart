import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/doctor_card.dart';
import 'package:medvise/common/widgets/doctor_specializations.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/utils/color.dart';

class FindDoctorScreen extends StatefulWidget {
  const FindDoctorScreen({super.key});

  @override
  State<FindDoctorScreen> createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: "Find a doctor"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              DoctorSpecializationButtons(),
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
