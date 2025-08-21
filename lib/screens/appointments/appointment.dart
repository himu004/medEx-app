import 'package:flutter/material.dart';
import 'package:medvise/screens/Home/widgets/appointment_card.dart';
import 'package:medvise/screens/appointments/booking/booking.dart';
import 'package:medvise/utils/color.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> upcomingAppointments = const [
    {
      'name': 'Dr. Liam Slater',
      'specialty': 'Dermatologist',
      'date': 'Tue 18 Mar, 2025',
      'time': '11:30 AM',
      'image': 'assets/doctor1.png',
    },
    {
      'name': 'Dr. Sandra Ballock',
      'specialty': 'Oncologist',
      'date': 'Sun 02 Mar, 2025',
      'time': '11:30 AM',
      'image': 'assets/doctor2.png',
    },
    {
      'name': 'Dr. Harvey Dent',
      'specialty': 'Dentist',
      'date': 'Tue 18 Mar, 2025',
      'time': '11:30 AM',
      'image': 'assets/doctor3.png',
    },
  ];

  final List<Map<String, dynamic>> completedAppointments = const [
    {
      'name': 'Dr. Sandra Ballock',
      'specialty': 'Oncologist',
      'date': 'Sun 02 Mar, 2025',
      'time': '11:30 AM',
      'image': 'assets/doctor2.png',
    },
  ];

  final List<Map<String, dynamic>> cancelledAppointments = const [
    {
      'name': 'Dr. Harvey Dent',
      'specialty': 'Dentist',
      'date': 'Tue 18 Mar, 2025',
      'time': '11:30 AM',
      'image': 'assets/doctor3.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('My Appointments'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAppointmentList(upcomingAppointments),
                _buildAppointmentList(completedAppointments),
                _buildAppointmentList(cancelledAppointments),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => BookingScreen()),
          );
        },
        label: const Text(
          'Book New Appointment',
          style: TextStyle(
            color: MColors.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MColors.primaryColor,
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold),
        tabs: const [
          Tab(text: 'Upcoming'),
          Tab(text: 'Completed'),
          Tab(text: 'Cancelled'),
        ],
      ),
    );
  }

  Widget _buildAppointmentList(List<Map<String, dynamic>> appointments) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ...appointments.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: AppointmentCard(
                  name: a['name'] ?? '',
                  specialty: a['specialty'] ?? '',
                  date: a['date'] ?? '',
                  time: a['time'] ?? '',
                  image: a['image'] ?? '',
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
