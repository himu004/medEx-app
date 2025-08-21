import 'package:flutter/material.dart';
import 'package:medvise/screens/nav_bar.dart';
import 'package:medvise/utils/color.dart';
import 'package:slider_button/slider_button.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // A state variable to control the visibility of the success screen.
  bool _showSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Step 2'),
        centerTitle: false,
        elevation: 0,
        backgroundColor: MColors.primaryBgColor,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: MColors.greyColor.withOpacity(0.3),
            height: 1.0,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Column(
              children: [
                _buildDoctorCard(),
                const SizedBox(height: 20),
                _buildPaymentSummary(),
                const SizedBox(height: 20),
                _buildPaymentMethods(),
                const SizedBox(height: 20),
                _buildPaymentForm(),
              ],
            ),
          ),
          // The success screen overlay, conditionally rendered.
          if (_showSuccess)
            Container(
              color: Colors.black54, // Semi-transparent overlay
              child: Center(child: _buildSuccessScreen()),
            ),
        ],
      ),
      bottomNavigationBar: _buildSlideToPayButton(),
    );
  }

  Widget _buildDoctorCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 40,
              // The asset path needs to be correct in your project.
              backgroundImage: AssetImage('assets/doctor1.png'),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dr. Andrew Nichales',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const Text(
                    'Cardiologist',
                    style: TextStyle(color: MColors.greyColor),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: MColors.primaryColor,
                      ),
                      const SizedBox(width: 5),
                      const Text('Fri, 28 Mar, 2025'),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: MColors.primaryColor,
                      ),
                      const SizedBox(width: 5),
                      const Text('10:00 AM'),
                    ],
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Change doctor',
                style: TextStyle(color: MColors.primaryColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryRow('Total amount', '\$99', isBold: true),
            const Text(
              '45 min video call',
              style: TextStyle(color: MColors.greyColor, fontSize: 14),
            ),
            const Divider(height: 30),
            _buildSummaryRow('Discount', '-\$10', color: Colors.green),
            const SizedBox(height: 10),
            _buildApplyCouponRow(),
            const Divider(height: 30),
            _buildSummaryRow('To pay', '\$89', isBold: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String title,
    String amount, {
    Color? color,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? MColors.fontColor : MColors.greyColor,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color ?? MColors.fontColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplyCouponRow() {
    return Row(
      children: [
        Icon(
          Icons.confirmation_number_outlined,
          color: MColors.primaryColor.withOpacity(0.6),
        ),
        const SizedBox(width: 8),
        const Text(
          'Apply coupon code',
          style: TextStyle(color: MColors.primaryColor),
        ),
        const Spacer(),
        Text('-\$0', style: TextStyle(color: MColors.greyColor)),
      ],
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Payment methods',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'See All',
                style: TextStyle(color: MColors.primaryColor),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildPaymentMethodChip('Card', isSelected: true),
              const SizedBox(width: 10),
              _buildPaymentMethodChip('E-banking'),
              SizedBox(width: 10),
              _buildPaymentMethodChip('E-Wallet'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodChip(String label, {bool isSelected = false}) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : MColors.fontColor,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      backgroundColor: isSelected ? MColors.primaryColor : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected
              ? MColors.primaryColor
              : MColors.greyColor.withOpacity(0.5),
        ),
      ),
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Card number'),
        const TextField(
          decoration: InputDecoration(
            hintText: '1234 5678 9901 1234',
            border: UnderlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: const [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Name of card holder'),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Stephanie Flores',
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Amount'),
                  TextField(
                    decoration: InputDecoration(
                      hintText: '\$89',
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: const [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Expiry date'),
                  TextField(
                    decoration: InputDecoration(
                      hintText: '12 Jan 2030',
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CVV'),
                  TextField(
                    decoration: InputDecoration(
                      hintText: '123',
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSlideToPayButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SliderButton(
        action: () async {
          debugPrint('Payment successful!');
          await Future.delayed(const Duration(milliseconds: 500));

          // Set the state to true to show the success screen.
          setState(() {
            _showSuccess = true;
          });

          // Returning false will prevent the slider from resetting,
          // which is the desired behavior for showing the success screen.
          return false;
        },
        label: const Text(
          'Slide to pay',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        buttonColor: MColors.primaryColor,
        backgroundColor: MColors.primaryColor,
        highlightedColor: Colors.white,
        baseColor: MColors.primaryColor,
        radius: 30,
        width: 350,
        height: 60,
      ),
    );
  }

  // The success screen widget.
  Widget _buildSuccessScreen() {
    return Container(
      margin: const EdgeInsets.all(32.0),
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Success checkmark icon.
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: const BoxDecoration(
              color: MColors.accentColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 48, color: Colors.white),
          ),
          const SizedBox(height: 16),
          // "Successful!" text.
          const Text(
            'Successful!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'You have successfully confirmed your appointment.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const Divider(height: 32, color: Colors.grey),
          // Transaction details.
          _buildTransactionDetails(),
          const SizedBox(height: 24),
          // "View appointment" button.
          ElevatedButton(
            onPressed: () {
              // Add navigation logic here.
              setState(() {
                _showSuccess = false; // Hide the success screen
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MColors.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text(
              'View appointment',
              style: TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          // "Go to home" text button.
          TextButton(
            onPressed: () {
              setState(() {
                _showSuccess = false;
              });
            },
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NavBar()),
                );
              },
              child: Text(
                'Go to home',
                style: TextStyle(color: MColors.primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget to build the transaction details rows.
  Widget _buildTransactionDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Transaction details',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _buildDetailRow('Booking ID:', '#A12345678'),
        _buildDetailRow('Doctor Name:', 'Dr. Andrew Nicholas'),
        _buildDetailRow('Transaction:', '#TXN20250318123456'),
        _buildDetailRow('Date:', 'March 15, 2025 | 10:30 AM'),
        _buildDetailRow('Paid Amount:', '\$89'),
        _buildDetailRow('Due Amount:', '\$0'),
      ],
    );
  }

  // Helper widget for a single detail row.
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
