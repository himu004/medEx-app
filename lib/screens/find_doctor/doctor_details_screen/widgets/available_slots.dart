import 'package:flutter/material.dart';

class AvailableSlots extends StatelessWidget {
  const AvailableSlots({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Available slots',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            Icon(Icons.calendar_today, size: 16, color: Colors.grey),
            SizedBox(width: 4),
            Text('27 Mar 2025', style: TextStyle(color: Colors.grey)),
            Spacer(),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
        const SizedBox(height: 16),
        _buildTimeSlots(),
      ],
    );
  }

  Widget _buildTimeSlots() {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: [
        _buildTimeSlot('10:00 AM', isSelected: true),
        _buildTimeSlot('11:00 AM'),
        _buildTimeSlot('12:00 PM'),
        _buildTimeSlot('01:30 PM'),
        _buildTimeSlot('15:30 PM'),
        _buildTimeSlot('16:00 PM'),
      ],
    );
  }

  Widget _buildTimeSlot(String time, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue[100] : Colors.grey[200],
        border: Border.all(color: isSelected ? Colors.blue : Colors.transparent),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        time,
        style: TextStyle(color: isSelected ? Colors.blue : Colors.black),
      ),
    );
  }
}