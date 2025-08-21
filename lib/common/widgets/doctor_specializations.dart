import 'package:flutter/material.dart';
import 'package:medvise/utils/color.dart';

class DoctorSpecializationButtons extends StatefulWidget {
  const DoctorSpecializationButtons({super.key});

  @override
  State<DoctorSpecializationButtons> createState() =>
      _DoctorSpecializationButtonsState();
}

class _DoctorSpecializationButtonsState
    extends State<DoctorSpecializationButtons> {
  int _selectedIndex = 0;

  final List<String> _specializations = [
    'All',
    'Cardiologist',
    'Neurologist',
    'Dermatologist',
    'Orthopedist',
    'Pediatrician',
    'Psychiatrist',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _specializations.asMap().entries.map((entry) {
          int index = entry.key;
          String text = entry.value;
          bool isSelected = _selectedIndex == index;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(text),
              selected: isSelected,
              selectedColor: MColors.primaryColor,
              backgroundColor: Color(0xFFE7F8FF),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : MColors.primaryColor,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
                side: BorderSide(
                  color: isSelected ? MColors.primaryColor : Colors.transparent,
                ),
              ),
              showCheckmark: false,
              onSelected: (selected) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
