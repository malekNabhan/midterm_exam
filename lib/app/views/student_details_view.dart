import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_exam/app/models/student.dart';

class StudentDetailsView extends StatelessWidget {
  const StudentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    Student s = Get.arguments;
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Column(
        children: [
          Text('name: ${s.name}'),
          Text('Id :${s.id}'),
          Text('Avg is : ${s.avg}%'),
        ],
      ),
    );
  }
}
