import 'package:get/get.dart';
import 'package:midterm_exam/app/student_binding.dart';
import 'package:midterm_exam/app/routes/routes.dart';
import 'package:midterm_exam/app/views/home_view.dart';
import 'package:midterm_exam/app/views/student_details_view.dart';

class AppPages {
  static List<GetPage> pages = [
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: StudentBinding(),
    ),
    GetPage(name: Routes.details, page: () => const StudentDetailsView()),
  ];
}
