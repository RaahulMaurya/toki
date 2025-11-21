// lib/screens/parents/home_parents.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class HomeParents extends StatefulWidget {
  const HomeParents({Key? key}) : super(key: key);

  @override
  _HomeParentsState createState() => _HomeParentsState();
}

class _HomeParentsState extends State<HomeParents> {
  int _currentIndex = 0;
  String _selectedLanguage = 'తెలుగు';
  bool _showAlert = true;

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  // Navigation methods wired to ParentsRoutes (update routes map separately)
  void _navigateToAttendance() => Navigator.pushNamed(context, ParentsRoutes.attendance);
  void _navigateToGrades() => Navigator.pushNamed(context, ParentsRoutes.grades);
  void _navigateToHomework() => Navigator.pushNamed(context, ParentsRoutes.homework);
  void _navigateToAnnouncements() => Navigator.pushNamed(context, ParentsRoutes.announcements);
  void _navigateToEvents() => Navigator.pushNamed(context, ParentsRoutes.events);
  void _navigateToBusTracking() => Navigator.pushNamed(context, ParentsRoutes.busTracking);
  void _navigateToTickets() => Navigator.pushNamed(context, ParentsRoutes.tickets);
  void _navigateToMoreOptions() => Navigator.pushNamed(context, ParentsRoutes.moreOptions);

  void _onBottomNavTap(int index) {
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        break;
      case 1:
        _navigateToBusTracking();
        break;
      case 2:
        _navigateToTickets();
        break;
      case 3:
        _navigateToMoreOptions();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),

            // main content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    // hero (orange)
                    CommonWidgets.parentsHero(
                      studentName: 'Ananya Sharma',
                      subtitle: 'Class 8B • Roll No. 12',
                      schoolInitial: 'A',
                      onTap: _navigateToMoreOptions,
                      statPills: [
                        CommonWidgets.statPill(value: '95%', label: 'Attendance'),
                        const SizedBox(width: 10),
                        CommonWidgets.statPill(value: 'A+', label: 'Grade'),
                        const SizedBox(width: 10),
                        CommonWidgets.statPill(value: '3', label: 'Homework'),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Alert banner
                    if (_showAlert) ...[
                      CommonWidgets.alertBanner(
                        title: 'Cyclone Alert – School Closed',
                        message:
                        'Due to severe cyclone warning, school will remain closed on October 21–22, 2025. Stay safe!',
                        onDismiss: () => setState(() => _showAlert = false),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Attendance card
                    CommonWidgets.card(
                      onTap: _navigateToAttendance,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.percent, title: 'Attendance', iconColor: CommonWidgets.successColor),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('This Month', style: CommonWidgets.bodyMedium()),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: CommonWidgets.successColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text('95.5%', style: CommonWidgets.bodySmall(color: CommonWidgets.successColor).copyWith(fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('Present: 21 days • Absent: 1 day', style: CommonWidgets.bodySmall()),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Latest grades card
                    CommonWidgets.card(
                      onTap: _navigateToGrades,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.star, title: 'Latest Grades', iconBackground: const Color(0xFFFFF7ED), iconColor: const Color(0xFFF59E0B)),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Mid-term Exam', style: CommonWidgets.bodyMedium()),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: CommonWidgets.successColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text('A+ Grade', style: CommonWidgets.bodySmall(color: CommonWidgets.successColor).copyWith(fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('Overall: 92% • Rank: 3rd', style: CommonWidgets.bodySmall()),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Today's Homework
                    CommonWidgets.card(
                      onTap: _navigateToHomework,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.assignment, title: 'Today\'s Homework', iconBackground: const Color(0xFFF5F3FF), iconColor: const Color(0xFF7C3AED)),
                          const SizedBox(height: 12),
                          _homeworkRow('Mathematics - Exercise 5.2', CommonWidgets.smallBadge(text: 'Due Today', backgroundColor: const Color(0xFFFFF3E0), textColor: const Color(0xFFF97316))),
                          const SizedBox(height: 10),
                          _homeworkRow('Science - Lab Report', CommonWidgets.smallBadge(text: 'Due Nov 12', backgroundColor: const Color(0xFFEFF6FF), textColor: const Color(0xFF3B82F6))),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Bus Tracking
                    CommonWidgets.card(
                      onTap: _navigateToBusTracking,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.directions_bus, title: 'Bus Tracking', iconBackground: const Color(0xFFFFF7ED), iconColor: const Color(0xFFF59E0B)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Container(width: 8, height: 8, decoration: BoxDecoration(color: CommonWidgets.successColor, shape: BoxShape.circle)),
                              const SizedBox(width: 8),
                              Expanded(child: Text('Bus Route 5 • KA-01-AB-1234', style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary))),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('Currently at: Sector 12 • ETA: 15 mins', style: CommonWidgets.bodySmall()),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: _navigateToBusTracking,
                            child: Text('View live tracking →', style: CommonWidgets.bodyMedium(color: CommonWidgets.infoColor).copyWith(fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Upcoming Events
                    CommonWidgets.card(
                      onTap: _navigateToEvents,
                      child: Column(
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.event, title: 'Upcoming Events', iconBackground: const Color(0xFFEFF6FF), iconColor: const Color(0xFF2563EB)),
                          const SizedBox(height: 12),
                          _eventRow('Parent-Teacher Meeting', 'Nov 15'),
                          const SizedBox(height: 10),
                          _eventRow('Annual Sports Day', 'Nov 25'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Recent Updates
                    CommonWidgets.card(
                      onTap: _navigateToAnnouncements,
                      child: Column(
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.update, title: 'Recent Updates', iconBackground: const Color(0xFFF7F2FF), iconColor: const Color(0xFF7C3AED)),
                          const SizedBox(height: 12),
                          _updateItem('New', '2 hours ago', 'School will remain closed on Nov 11 due to public holiday'),
                          const SizedBox(height: 12),
                          _updateItem(null, 'Yesterday', 'Mid-term exam results published. Check Grades section.'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // My Tickets
                    CommonWidgets.card(
                      onTap: _navigateToTickets,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonWidgets.cardHeader(icon: Icons.confirmation_number, title: 'My Tickets', iconBackground: const Color(0xFFEFFBF7), iconColor: const Color(0xFF10B981)),
                          const SizedBox(height: 12),
                          Text('Active: 1 • Resolved: 3', style: CommonWidgets.bodySmall()),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: _navigateToTickets,
                            child: Row(
                              children: [
                                Text('View all tickets', style: CommonWidgets.bodyMedium(color: CommonWidgets.infoColor).copyWith(fontWeight: FontWeight.w600)),
                                const SizedBox(width: 6),
                                Icon(Icons.arrow_forward, size: 16, color: CommonWidgets.infoColor),
                              ],
                            ),
                          )
                        ],
                      ),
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
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }

  // Helpers for card content
  Widget _homeworkRow(String text, Widget badge) {
    return Row(
      children: [
        Expanded(child: Text(text, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500))),
        const SizedBox(width: 8),
        badge,
      ],
    );
  }

  Widget _eventRow(String title, String date) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
        Text(date, style: CommonWidgets.bodySmall()),
      ],
    );
  }

  Widget _updateItem(String? tag, String time, String message) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (tag != null)
              CommonWidgets.smallBadge(text: tag, backgroundColor: const Color(0xFFFFEFF3), textColor: const Color(0xFFF97316)),
            if (tag != null) const SizedBox(width: 8),
            Text(time, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
          ],
        ),
        const SizedBox(height: 6),
        Text(message, style: CommonWidgets.bodySmall(color: CommonWidgets.textPrimary)),
      ],
    );
  }
}
