// lib/screens/parents/events_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({Key? key}) : super(key: key);

  @override
  _EventsPageState createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  String _selectedLanguage = 'తెలుగు';

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, ParentsRoutes.home);
    } else if (index == 1) {
      Navigator.pushNamed(context, ParentsRoutes.busTracking);
    } else if (index == 2) {
      Navigator.pushNamed(context, ParentsRoutes.tickets);
    } else if (index == 3) {
      Navigator.pushNamed(context, ParentsRoutes.moreOptions);
    }
  }

  final List<Map<String, dynamic>> _events = [
    {
      'type': 'Meeting',
      'title': 'Parent-Teacher Meeting',
      'subtitle': 'Discuss your child\'s progress with class teacher',
      'date': 'Nov 15, 2025',
      'time': '10:00 AM - 1:00 PM',
      'location': 'Class 8B Classroom',
      'color': CommonWidgets.infoColor,
    },
    {
      'type': 'Sports',
      'title': 'Annual Sports Day',
      'subtitle': 'Annual sports competition for all classes',
      'date': 'Nov 25, 2025',
      'time': '8:00 AM - 4:00 PM',
      'location': 'School Ground',
      'color': CommonWidgets.successColor,
    },
    {
      'type': 'Exhibition',
      'title': 'Science Exhibition',
      'subtitle': 'Students showcase their science projects',
      'date': 'Dec 5, 2025',
      'time': '9:00 AM - 3:00 PM',
      'location': 'School Auditorium',
      'color': Colors.purple,
    },
    {
      'type': 'Holiday',
      'title': 'Winter Break',
      'subtitle': 'School closed for winter vacation',
      'date': 'Dec 15 - Dec 31, 2025',
      'time': 'All Day',
      'location': '-',
      'color': CommonWidgets.warningColor,
    },
    {
      'type': 'Celebration',
      'title': 'Republic Day Celebration',
      'subtitle': 'Flag hoisting and cultural programs',
      'date': 'Jan 26, 2026',
      'time': '9:00 AM - 12:00 PM',
      'location': 'School Ground',
      'color': CommonWidgets.errorColor,
    },
    {
      'type': 'Exam',
      'title': 'Final Exams',
      'subtitle': 'Annual final examinations',
      'date': 'Feb 10 - Feb 20, 2026',
      'time': '9:00 AM - 12:00 PM',
      'location': 'Exam Halls',
      'color': CommonWidgets.warningColor,
    },
    {
      'type': 'Event',
      'title': 'Annual Day Function',
      'subtitle': 'Annual cultural program and prize distribution',
      'date': 'Mar 15, 2026',
      'time': '5:00 PM - 8:00 PM',
      'location': 'School Auditorium',
      'color': CommonWidgets.textSecondary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Top app header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    _buildBlueHeader(),
                    const SizedBox(height: 14),
                    // Section Title
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 0, bottom: 8),
                        child: Text('All Upcoming Events', style: CommonWidgets.titleLarge()),
                      ),
                    ),
                    // Event cards
                    Column(
                      children: _events.map((e) => _buildEventCard(e)).toList(),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.bottomNavigationBar(
        currentIndex: 0,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildBlueHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back + avatar row
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_back, color: CommonWidgets.infoColor),
                ),
              ),
              const Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, color: CommonWidgets.infoColor),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Upcoming Events', style: CommonWidgets.headlineMedium(color: Colors.white)),
          const SizedBox(height: 14),

          // Inner dark blue summary card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF163E8A),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Events This Academic Year',
                          style: CommonWidgets.bodyMedium(color: Colors.white.withOpacity(0.9))),
                      const SizedBox(height: 8),
                      const Text('7', style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Important dates to remember',
                          style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.8))),
                    ],
                  ),
                ),
                Icon(Icons.event_available, size: 40, color: Colors.white.withOpacity(0.85)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    final Color typeColor = event['color'] as Color;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: CommonWidgets.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // event type badge + title
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.event, color: typeColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets.badge(
                        text: event['type'] as String,
                        backgroundColor: typeColor.withOpacity(0.12),
                        textColor: typeColor,
                        horizontalPadding: 10,
                        verticalPadding: 6,
                      ),
                      const SizedBox(height: 6),
                      Text(event['title'] as String, style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
                      const SizedBox(height: 6),
                      Text(event['subtitle'] as String, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // details
            Column(
              children: [
                _detailRow(Icons.calendar_today, event['date'] as String),
                const SizedBox(height: 8),
                _detailRow(Icons.access_time, event['time'] as String),
                const SizedBox(height: 8),
                _detailRow(Icons.location_on, event['location'] as String),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: CommonWidgets.textSecondary),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary))),
      ],
    );
  }
}