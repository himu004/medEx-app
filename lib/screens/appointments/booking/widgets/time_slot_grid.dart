import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class TimeSlotGrid extends StatelessWidget {
  final List<String> timeSlots;
  final String selectedTime;
  final ValueChanged<String> onTimeSelected;

  const TimeSlotGrid({
    super.key,
    required this.timeSlots,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      children: timeSlots.map((time) {
        final isSelected = time == selectedTime;
        return SizedBox(
          width: MediaQuery.of(context).size.width / 3 - 20,
          child: ElevatedButton(
            onPressed: () => onTimeSelected(time),
            style: ElevatedButton.styleFrom(
              foregroundColor: isSelected ? Colors.white : MColors.primaryColor,
              backgroundColor: isSelected
                  ? MColors.primaryColor
                  : const Color(0xFFE0F0FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: isSelected ? 4 : 0,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Text(time),
          ),
        );
      }).toList(),
    );
  }
}
