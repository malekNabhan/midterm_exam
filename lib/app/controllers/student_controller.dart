import 'package:get/get.dart';
import 'package:midterm_exam/app/models/student.dart';

class StudentController extends GetxController {
  RxList<Student> students = <Student>[].obs;

  @override
  void onInit() {
    super.onInit();
    students.add(Student(name: 'Malek Nabhan', id: 1, avg: 90));
    students.add(Student(name: 'Ahmed Nabhan', id: 2, avg: 90));
    students.add(Student(name: 'Ali Nabhan', id: 3, avg: 90));
    students.add(Student(name: 'Omer Nabhan', id: 4, avg: 90));
  }

  void removeStudent(int index) {
    students.removeAt(index);
    update();
  }

  void addStudent(String name, int id, double avg) {
    students.add(Student(name: name, id: id, avg: avg));
    update();
    Get.back();
  }
}
