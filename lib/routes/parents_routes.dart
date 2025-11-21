// lib/routes/parents_routes.dart
import 'package:flutter/material.dart';
import '../screens/parents/home_parents.dart';
import '../screens/parents/attendance_record_page.dart';
import '../screens/parents/grades_page.dart';
import '../screens/parents/homework_page.dart';
import '../screens/parents/announcements_page.dart';
import '../screens/parents/events_page.dart';
import '../screens/parents/bus_tracking_page.dart';
import '../screens/parents/tickets_page.dart';
import '../screens/parents/raise_ticket_page.dart';
import '../screens/parents/more_options_page.dart';

class ParentsRoutes {
  // Parent-specific routes
  static const String home = '/parents/home';
  static const String attendance = '/parents/attendance';
  static const String grades = '/parents/grades';
  static const String homework = '/parents/homework';
  static const String announcements = '/parents/announcements';
  static const String events = '/parents/events';
  static const String busTracking = '/parents/bus-tracking';
  static const String tickets = '/parents/tickets';
  static const String raiseTicket = '/parents/raise-ticket';
  static const String moreOptions = '/parents/more-options';
  static const String profile = '/parents/profile';
  static const String settings = '/parents/settings';
  static const String academicCalendar = '/parents/academic-calendar';
  static const String support = '/parents/support';
  static const String contactSchool = '/parents/contact-school';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeParents());
      case attendance:
        return MaterialPageRoute(builder: (_) => AttendanceRecordPage());
      case grades:
        return MaterialPageRoute(builder: (_) => GradesPage());
      case homework:
        return MaterialPageRoute(builder: (_) => HomeworkPage());
      case announcements:
        return MaterialPageRoute(builder: (_) => AnnouncementsPage());
      case events:
        return MaterialPageRoute(builder: (_) => EventsPage());
      case busTracking:
        return MaterialPageRoute(builder: (_) => BusTrackingPage());
      case tickets:
        return MaterialPageRoute(builder: (_) => TicketsPage());
      case raiseTicket:
        return MaterialPageRoute(builder: (_) => RaiseTicketPage());
      case moreOptions:
        return MaterialPageRoute(builder: (_) => MoreOptionsPage());
      default:
        return null;
    }
  }
}