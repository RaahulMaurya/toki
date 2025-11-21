// lib/routes/fleet_manager_routes.dart
import 'package:flutter/material.dart';

// Import existing screens
import '../screens/fleet_manager/home_fleet_manager.dart';
import '../screens/fleet_manager/fleet_overview.dart';
import '../screens/fleet_manager/fleet_driver_profile.dart';
import '../screens/fleet_manager/fleet_more_options.dart';
import '../screens/fleet_manager/fleet_route_drivers.dart';
import '../screens/fleet_manager/fleet_search_routes.dart';
import '../screens/fleet_manager/fleet_ticket_detail.dart';
import '../screens/fleet_manager/fleet_tickets.dart';

// Create the missing FleetTrips class
class FleetTrips extends StatelessWidget {
  final String? shift;
  final String? date;

  const FleetTrips({Key? key, this.shift, this.date}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fleet Trips'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.directions_bus, size: 64, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              'Fleet Trips Management',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            if (shift != null) Text('Shift: $shift'),
            if (date != null) Text('Date: $date'),
            const SizedBox(height: 16),
            const Text('Trip management interface coming soon...'),
          ],
        ),
      ),
    );
  }
}

/// Small fallback so the app still builds when a screen is missing.
class MissingScreen extends StatelessWidget {
  final String name;
  const MissingScreen({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Missing: $name')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            'Screen "$name" is not implemented or not imported.\n'
                'Put the file in lib/screens/fleet_manager/ and restart the app.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class FleetManagerRoutes {
  // canonical route strings
  static const String home = '/fleet/dashboard';
  static const String overview = '/fleet/overview';
  static const String trips = '/fleet/trips';
  static const String tripHistory = '/fleet/trip-history';
  static const String routes = '/fleet/routes';
  static const String drivers = '/fleet/drivers';
  static const String busOverview = '/fleet/bus-overview';
  static const String search = '/fleet/search';
  static const String tickets = '/fleet/tickets';
  static const String moreOptions = '/fleet/more';

  // helper patterns (we detect IDs by path segments)
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final name = settings.name ?? '';
    final uri = Uri.parse(name);

    // exact, simple mappings
    if (uri.path == home) {
      return MaterialPageRoute(builder: (_) => const HomeFleetManager());
    }
    if (uri.path == overview) {
      return MaterialPageRoute(builder: (_) => const FleetOverview());
    }
    if (uri.path == trips) {
      // Query params can provide shift/date like: /fleet/trips?shift=morning&date=2025-11-21
      final qp = uri.queryParameters;
      return MaterialPageRoute(
        builder: (_) => FleetTrips(
          shift: qp['shift'],
          date: qp['date'],
        ),
      );
    }
    if (uri.path == moreOptions) {
      return MaterialPageRoute(builder: (_) => const FleetMoreOptions());
    }

    // tickets list / detail
    if (uri.path == tickets) {
      return MaterialPageRoute(builder: (_) => const FleetTickets());
    }
    if (uri.pathSegments.length >= 3 &&
        uri.pathSegments[0] == 'fleet' &&
        uri.pathSegments[1] == 'tickets') {
      // /fleet/tickets/<ticketId>
      final ticketId = uri.pathSegments.length >= 3 ? uri.pathSegments[2] : '';
      if (ticketId.isEmpty) {
        return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'TicketDetail (missing id)'));
      }
      return MaterialPageRoute(builder: (_) => FleetTicketDetail(ticketId: ticketId));
    }

    // search routes and route drivers
    if (uri.path == '/fleet/search/routes') {
      return MaterialPageRoute(builder: (_) => const FleetSearchRoutes());
    }
    if (uri.pathSegments.length >= 5 &&
        uri.pathSegments[0] == 'fleet' &&
        uri.pathSegments[1] == 'search' &&
        uri.pathSegments[2] == 'routes' &&
        uri.pathSegments[4] == 'drivers') {
      // /fleet/search/routes/<routeId>/drivers
      final routeId = uri.pathSegments[3];
      return MaterialPageRoute(builder: (_) => FleetRouteDrivers(routeId: routeId));
    }

    // driver profile pattern: /fleet/driver/<driverId>/profile
    if (uri.pathSegments.length >= 4 &&
        uri.pathSegments[0] == 'fleet' &&
        uri.pathSegments[1] == 'driver' &&
        uri.pathSegments[3] == 'profile') {
      final driverId = uri.pathSegments[2];
      return MaterialPageRoute(builder: (_) => FleetDriverProfile(driverId: driverId));
    }

    // placeholders for screens you haven't given me yet (so the app still builds)
    if (uri.path == tripHistory) {
      return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'FleetTripHistory'));
    }
    if (uri.path == routes) {
      return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'FleetRoutes'));
    }
    if (uri.path == drivers) {
      return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'FleetDrivers'));
    }
    if (uri.path == busOverview) {
      return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'FleetBusOverview'));
    }
    if (uri.path == search) {
      return MaterialPageRoute(builder: (_) => const MissingScreen(name: 'FleetSearch'));
    }

    // nothing matched — let the higher-level router handle it or show 404
    return null;
  }
}