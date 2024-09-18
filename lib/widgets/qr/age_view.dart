import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserInfo extends StatelessWidget {
  final String dateOfBirth;

  const UserInfo({super.key, required this.dateOfBirth});

  int _calculateAge(String dateOfBirth) {
    DateTime birthDate = DateFormat('yyyy-MM-dd').parse(dateOfBirth);
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;

    // Adjust if the birth date has not occurred yet this year
    if (currentDate.month < birthDate.month ||
        (currentDate.month == birthDate.month &&
            currentDate.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  @override
  Widget build(BuildContext context) {
    int age = _calculateAge(dateOfBirth);

    return Text('$age');
  }
}
