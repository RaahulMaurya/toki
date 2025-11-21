import 'package:flutter/material.dart';
import '../screens/driver/home_driver.dart';
import '../screens/driver/trip_detail_page.dart';
import '../screens/driver/trip_completed_page.dart';
import '../screens/driver/trip_history_page.dart';

class DriverRoutes {
  // Driver-specific routes
  static const String home = '/driver/home';
  static const String tripDashboard = '/driver/trip/dashboard';
  static const String tripDetail = '/driver/trip/:tripId';
  static const String tripCompleted = '/driver/trip/:tripId/completed';
  static const String tripHistory = '/driver/trip/history';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name!);
    
    switch (uri.path) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeDriver());
      case tripDashboard:
        return MaterialPageRoute(builder: (_) => HomeDriver());
      case tripDetail:
        final tripId = uri.pathSegments.last;
        return MaterialPageRoute(builder: (_) => TripDetailPage(tripId: tripId));
      case tripCompleted:
        final tripId = uri.pathSegments[uri.pathSegments.length - 2];
        return MaterialPageRoute(builder: (_) => TripCompletedPage(tripId: tripId));
      case tripHistory:
        return MaterialPageRoute(builder: (_) => TripHistoryPage());
      default:
        return null;
    }
  }
}

TripDetailPage({required String tripId}) {
}