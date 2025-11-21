import 'package:flutter/material.dart';
import '../screens/principal/home_principal.dart';
import '../screens/principal/attendance_overview_page.dart';
import '../screens/principal/grades_analytics_page.dart';
import '../screens/principal/search_principal_page.dart';
import '../screens/principal/more_options_principal.dart';
import '../screens/principal/class_details_page.dart';
import '../screens/principal/teacher_profile_page.dart';
import '../screens/principal/student_profile_page.dart';
import '../screens/principal/staff_search_page.dart';

class PrincipalRoutes {
  // Principal specific routes
  static const String home = '/principal/home';
  static const String attendanceOverview = '/principal/attendance-overview';
  static const String gradesAnalytics = '/principal/grades-analytics';
  static const String search = '/principal/search';
  static const String moreOptions = '/principal/more-options';
  static const String classDetails = '/principal/class-details';
  static const String teacherProfile = '/principal/teacher-profile';
  static const String studentProfile = '/principal/student-profile';
  static const String staffSearch = '/principal/staff-search';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomePrincipal());
      case attendanceOverview:
        return MaterialPageRoute(builder: (_) => AttendanceOverviewPage());
      case gradesAnalytics:
        return MaterialPageRoute(builder: (_) => GradesAnalyticsPage());
      case search:
        return MaterialPageRoute(builder: (_) => SearchPrincipalPage());
      case moreOptions:
        return MaterialPageRoute(builder: (_) => MoreOptionsPrincipal());
      case classDetails:
        final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => ClassDetailsPage(classData: args['classData']));
      case teacherProfile:
        final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => TeacherProfilePage(teacherData: args['teacherData']));
      case studentProfile:
        final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => StudentProfilePage(studentData: args['studentData']));
      case staffSearch:
        return MaterialPageRoute(builder: (_) => StaffSearchPage());
      default:
        return null;
    }
  }
}