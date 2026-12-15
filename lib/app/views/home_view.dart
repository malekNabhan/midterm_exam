import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_exam/app/controllers/student_controller.dart';
import 'package:midterm_exam/app/routes/routes.dart';
import 'package:midterm_exam/app/views/add_student_dialog.dart';

class HomeView extends GetView<StudentController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Column(
          children: [
            const Text('UCAS'),
            GetBuilder<StudentController>(
              builder: (c) => Text('${c.students.length} student'),
            ),
          ],
        ),
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.students.length,
          itemBuilder: (context, i) {
            final s = controller.students[i];
            return Card(
              child: ListTile(
                onTap: () => Get.toNamed(Routes.details, arguments: s),
                title: Text('name: ${s.name}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Id :${s.id}',
                      style: const TextStyle(color: Colors.yellow),
                    ),
                    Text(
                      'Avg is : ${s.avg}%',
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.close, color: Colors.amber),
                  onPressed: () => controller.removeStudent(i),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Get.dialog(AddStudentDialog()),
          child: const Text('Add'),
        ),
      ),
    );
  }
}
