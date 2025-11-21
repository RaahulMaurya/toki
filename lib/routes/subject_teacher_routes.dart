import 'package:flutter/material.dart';
import '../screens/subject_teacher/home_subject_teacher.dart';
import '../screens/subject_teacher/tasks_list_page.dart';
import '../screens/subject_teacher/task_details_page.dart';
import '../screens/subject_teacher/weekly_schedule_page.dart';
import '../screens/subject_teacher/attendance_summary_page.dart';
import '../screens/subject_teacher/class_attendance_detail_page.dart';
import '../screens/subject_teacher/approvals_page.dart';
import '../screens/subject_teacher/profile_page.dart';

class SubjectTeacherRoutes {
  // Subject Teacher specific routes
  static const String home = '/subject-teacher/home';
  static const String tasks = '/subject-teacher/tasks';
  static const String taskDetails = '/subject-teacher/task-details';
  static const String schedule = '/subject-teacher/schedule';
  static const String attendance = '/subject-teacher/attendance';
  static const String classAttendance = '/subject-teacher/class-attendance';
  static const String approvals = '/subject-teacher/approvals';
  static const String profile = '/subject-teacher/profile';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeSubjectTeacher());
      case tasks:
        return MaterialPageRoute(builder: (_) => TasksListPage());
      case taskDetails:
        final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => TaskDetailsPage(taskData: args['taskData']));
      case schedule:
        return MaterialPageRoute(builder: (_) => WeeklySchedulePage());
      case attendance:
        return MaterialPageRoute(builder: (_) => AttendanceSummaryPage());
      case classAttendance:
        final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => ClassAttendanceDetailPage(classData: args['classData']));
      case approvals:
        return MaterialPageRoute(builder: (_) => ApprovalsPage());
      case profile:
        return MaterialPageRoute(builder: (_) => ProfilePage());
      default:
        return null;
    }
  }
}