import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/mobile_login_page.dart';
import 'screens/otp_verification_page.dart';
import 'screens/parents/home_parents.dart';
import 'screens/class_teacher/home_class_teacher.dart';
import 'screens/subject_teacher/home_subject_teacher.dart';
import 'screens/fleet_manager/home_fleet_manager.dart';
import 'screens/driver/home_driver.dart';
import 'screens/principal/home_principal.dart';
import 'routes/parents_routes.dart';
import 'routes/class_teacher_routes.dart';
import 'routes/subject_teacher_routes.dart';
import 'routes/fleet_manager_routes.dart';
import 'routes/driver_routes.dart';
import 'routes/principal_routes.dart';

class Routes {
  static const String splash = '/';
  static const String mobileLogin = '/mobile-login';
  static const String otpVerification = '/otp-verification';
  static const String parentsHome = '/parents/home';
  static const String classTeacherHome = '/class-teacher/home';
  static const String subjectTeacherHome = '/subject-teacher/home';
  static const String fleetManagerHome = '/fleet-manager/home';
  static const String driverHome = '/driver/home';
  static const String principalHome = '/principal/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case mobileLogin:
        return MaterialPageRoute(builder: (_) => const MobileLoginPage());
      case otpVerification:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => OtpVerificationPage(
            mobileNumber: args?['mobileNumber'] ?? '',
          ),
        );
      case parentsHome:
        return MaterialPageRoute(builder: (_) => const HomeParents());
      case classTeacherHome:
        return MaterialPageRoute(builder: (_) => const HomeClassTeacher());
      case subjectTeacherHome:
        return MaterialPageRoute(builder: (_) => const HomeSubjectTeacher());
      case fleetManagerHome:
        return MaterialPageRoute(builder: (_) => const HomeFleetManager());
      case driverHome:
        return MaterialPageRoute(builder: (_) => const HomeDriver());
      case principalHome:
        return MaterialPageRoute(builder: (_) => const HomePrincipal());

      default:
      // Check all route handlers
        final parentsRoute = ParentsRoutes.generateRoute(settings);
        if (parentsRoute != null) return parentsRoute;

        final classTeacherRoute = ClassTeacherRoutes.generateRoute(settings);
        if (classTeacherRoute != null) return classTeacherRoute;

        final subjectTeacherRoute = SubjectTeacherRoutes.generateRoute(settings);
        if (subjectTeacherRoute != null) return subjectTeacherRoute;

        final fleetManagerRoute = FleetManagerRoutes.generateRoute(settings);
        if (fleetManagerRoute != null) return fleetManagerRoute;

        final driverRoute = DriverRoutes.generateRoute(settings);
        if (driverRoute != null) return driverRoute;

        final principalRoute = PrincipalRoutes.generateRoute(settings);
        if (principalRoute != null) return principalRoute;

        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}