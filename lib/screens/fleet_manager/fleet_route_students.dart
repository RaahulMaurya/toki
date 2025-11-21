import 'package:flutter/material.dart';
import '../../routes/fleet_manager_routes.dart';
import '../../widgets/common_widgets.dart';

class FleetRouteStudents extends StatefulWidget {
  final String routeId;

  const FleetRouteStudents({Key? key, required this.routeId}) : super(key: key);

  @override
  _FleetRouteStudentsState createState() => _FleetRouteStudentsState();
}

class _FleetRouteStudentsState extends State<FleetRouteStudents> {
  String _selectedLanguage = 'తెలుగు';
  int _currentIndex = 1;

  // Sample data
  final Map<String, dynamic> _routeData = {
    'id': 'route1',
    'name': 'Route 1 - North Zone',
    'totalStudents': 3,
    'students': [
      {
        'id': 'student1',
        'name': 'Rahul Sharma',
        'class': '8A',
        'rollNo': '15',
        'location': 'Sector 10 Square'
      },
      {
        'id': 'student2', 
        'name': 'Priya Patel',
        'class': '8B',
        'rollNo': '22',
        'location': 'Sector 11 Park'
      },
      {
        'id': 'student3',
        'name': 'Aarav Kumar',
        'class': '8C', 
        'rollNo': '08',
        'location': 'Sector 12 Main Road'
      },
    ]
  };

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, FleetManagerRoutes.home);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, FleetManagerRoutes.search);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, FleetManagerRoutes.tickets);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, FleetManagerRoutes.moreOptions);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F7FB),
      body: SafeArea(
        child: Column(
          children: [
            // Top App Header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
            ),
            
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Teal Header Block
                    _buildTealHeader(),
                    
                    // Students List
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: _routeData['students'].map<Widget>((student) {
                          return _buildStudentCard(student);
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.buildFleetBottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildTealHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: CommonWidgets.fleetTealGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Back Button
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: CommonWidgets.iconCircle(
                  icon: Icons.arrow_back,
                  backgroundColor: Colors.white,
                  iconColor: Color(0xFF0D9488),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          
          // Title
          Row(
            children: [
              Text(
                'Students on Route',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          
          // Route Info Card
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFF0E8077),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _routeData['name'],
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${_routeData['totalStudents']} students',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStudentCard(Map<String, dynamic> student) {
    return GestureDetector(
      onTap: () {
        // Navigate to student profile
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Color(0xFFE6E7EA)),
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(0xFF2563EB),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  student['name'][0],
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12),
            
            // Student Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student['name'],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${student['class']} • Roll No. ${student['rollNo']}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: Color(0xFF0EA5E9)),
                      SizedBox(width: 4),
                      Text(
                        student['location'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF0EA5E9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}