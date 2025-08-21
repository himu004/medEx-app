import 'package:flutter/material.dart';
import 'package:medvise/screens/find_doctor/doctor_details_screen/widgets/available_slots.dart';
import 'package:medvise/screens/find_doctor/doctor_details_screen/widgets/doctor_info_card.dart';
import 'package:medvise/screens/find_doctor/doctor_details_screen/widgets/experience_item.dart';
import 'package:medvise/screens/find_doctor/doctor_details_screen/widgets/review_item.dart';
import 'package:medvise/utils/color.dart';

class DoctorDetailsScreen extends StatefulWidget {
  const DoctorDetailsScreen({super.key});

  @override
  _DoctorDetailsScreenState createState() => _DoctorDetailsScreenState();
}

class _DoctorDetailsScreenState extends State<DoctorDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
        title: const Text('Doctor details'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: MColors.primaryBgColor,
      body: Column(
        children: [
          const DoctorInfoCard(),
          const SizedBox(height: 16),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildInformationTab(),
                _buildExperienceTab(),
                _buildReviewsTab(),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            color: Colors.blue[600],
            borderRadius: BorderRadius.circular(20),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.black,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Informations'),
            Tab(text: 'Experience'),
            Tab(text: 'Reviews'),
          ],
        ),
      ),
    );
  }

  Widget _buildInformationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Lorem ipsum dolor sit amet consectetur. Amet ultrices ullamcorper blandit et faucibus duis odio consectetur. Nisl massa duis et sit maecenas erat id erat enim. Leo nascetur viverra gravida eget tempus tellus etiam. Neque praesent vel aenean magna nisi egestas felis lorem...Read more',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          AvailableSlots(),
        ],
      ),
    );
  }

  Widget _buildExperienceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          ExperienceItem(
            title: 'Cardio Trust Hospital',
            subTitle: 'Senior Cardiologist',
            years: '2022 - Present',
          ),
          ExperienceItem(
            title: 'Johns Hopkins Hospital',
            subTitle: 'Consultant Cardiologist',
            years: '2016 - 2022',
          ),
          ExperienceItem(
            title: 'Cleveland Clinic',
            subTitle: 'Resident Doctor (Cardiology)',
            years: '2012 - 2016',
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          ReviewItem(
            name: 'Consectetur Tellus Volutpat',
            date: 'January 1, 2025',
            rating: 5,
            comment: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
          ),
          ReviewItem(
            name: 'Erat Maecenas Id Tellus In',
            date: 'August 1, 2024',
            rating: 4,
            comment: 'Ullamcorper fermentum mi curtus et. Elementum ut.',
          ),
          ReviewItem(
            name: 'Aliquet Amet Quam',
            date: 'December 1, 2023',
            rating: 5,
            comment: 'Integer eget purus egeto ligula pretium eleifend.',
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text(
                  'Send message',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text(
                  'Book appointment',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
