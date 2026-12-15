import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_exam/app/controllers/student_controller.dart';

class AddStudentDialog extends GetView<StudentController> {
  AddStudentDialog({super.key});

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController avgCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Student'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add name Student', style: TextStyle(color: Colors.green)),
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(hintText: 'Name Student'),
          ),
          const Text('Add id Stud ent', style: TextStyle(color: Colors.green)),
          TextField(
            controller: idCtrl,
            decoration: const InputDecoration(hintText: 'Id Student'),
          ),
          const Text('AVG', style: TextStyle(color: Colors.green)),
          TextField(
            controller: avgCtrl,
            decoration: const InputDecoration(hintText: 'Avg'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => controller.addStudent(
            nameCtrl.text,
            int.parse(idCtrl.text),
            double.parse(avgCtrl.text),
          ),
          child: const Text('Add'),
        ),
      ],
    );
  }
}
