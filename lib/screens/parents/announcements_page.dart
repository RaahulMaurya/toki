// lib/screens/parents/announcements_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class AnnouncementsPage extends StatefulWidget {
  const AnnouncementsPage({Key? key}) : super(key: key);

  @override
  _AnnouncementsPageState createState() => _AnnouncementsPageState();
}

class _AnnouncementsPageState extends State<AnnouncementsPage> {
  String _selectedLanguage = 'తెలుగు';

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    if (index == 0) Navigator.pushReplacementNamed(context, ParentsRoutes.home);
    else if (index == 1) Navigator.pushNamed(context, ParentsRoutes.busTracking);
    else if (index == 2) Navigator.pushNamed(context, ParentsRoutes.tickets);
    else if (index == 3) Navigator.pushNamed(context, ParentsRoutes.moreOptions);
  }

  final List<Map<String, dynamic>> _announcements = [
    {
      'tag': 'New',
      'time': '2 hours ago',
      'title': 'School Holiday on November 11',
      'message': 'School will remain closed on Nov 11, 2025 due to public holiday. Regular classes will resume on Nov 12.',
      'postedBy': 'Principal',
      'color': Colors.pink,
    },
    {
      'tag': 'New',
      'time': 'Yesterday',
      'title': 'Mid-term Results Published',
      'message': 'Mid-term examination results have been published. Please check the Grades section to view your child\'s performance.',
      'postedBy': 'Principal',
      'color': Colors.pink,
    },
    {
      'tag': null,
      'time': '2 days ago',
      'title': 'Parent-Teacher Meeting on Nov 15',
      'message': 'Parent-Teacher meeting is scheduled for November 15, 2025 from 10:00 AM to 1:00 PM. Please make sure to attend.',
      'postedBy': 'Principal',
      'color': CommonWidgets.warningColor,
    },
    {
      'tag': null,
      'time': '3 days ago',
      'title': 'Winter Uniform Notice',
      'message': 'Students are requested to wear winter uniform starting from November 15, 2025. Summer uniform will not be allowed after this date.',
      'postedBy': 'Principal',
      'color': CommonWidgets.warningColor,
    },
    {
      'tag': null,
      'time': '4 days ago',
      'title': 'Library Book Return Reminder',
      'message': 'All library books must be returned by November 20, 2025. Late fees will be applicable after the due date.',
      'postedBy': 'Principal',
      'color': CommonWidgets.infoColor,
    },
    {
      'tag': null,
      'time': '5 days ago',
      'title': 'Annual Sports Day Registration',
      'message': 'Registration for Annual Sports Day 2025 is now open. Please contact the sports department to register your child.',
      'postedBy': 'Principal',
      'color': CommonWidgets.infoColor,
    },
    {
      'tag': null,
      'time': '1 week ago',
      'title': 'Flu Vaccination Camp',
      'message': 'A flu vaccination camp will be organized on November 18, 2025. Parents can opt-in through the school office.',
      'postedBy': 'Health Dept',
      'color': CommonWidgets.infoColor,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // App header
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
                    _buildRedHeader(),
                    const SizedBox(height: 12),

                    // Section title
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Row(
                        children: [
                          Text('All Announcements', style: CommonWidgets.titleLarge()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // List
                    Column(
                      children: _announcements.map((a) => _buildAnnouncementCard(a)).toList(),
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

  Widget _buildRedHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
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
                  child: Icon(Icons.arrow_back, color: Color(0xFFEF4444)),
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
                child: Icon(Icons.person, color: Color(0xFFEF4444)),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Title row
          Align(
            alignment: Alignment.centerLeft,
            child: Text('School Announcements', style: CommonWidgets.headlineMedium(color: Colors.white)),
          ),

          const SizedBox(height: 12),

          // Recent updates card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFB91C1C),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // left block
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Recent Updates', style: CommonWidgets.titleMedium(color: Colors.white)),
                      const SizedBox(height: 8),
                      const Text('2', style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text('New announcements since your last visit', style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.95))),
                    ],
                  ),
                ),

                // icon
                Icon(Icons.notifications_active, color: Colors.white.withOpacity(0.85), size: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(Map<String, dynamic> data) {
    final String? tag = data['tag'] as String?;
    final String time = data['time'];
    final String title = data['title'];
    final String message = data['message'];
    final String postedBy = data['postedBy'];
    final Color iconColor = data['color'] as Color;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: CommonWidgets.borderColor),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // top row: icon + time / tag
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.info_outline, color: iconColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (tag != null) ...[
                            CommonWidgets.badge(
                              text: tag,
                              backgroundColor: Colors.pink.withOpacity(0.1),
                              textColor: Colors.pink,
                              horizontalPadding: 10,
                              verticalPadding: 4,
                            ),
                            const SizedBox(height: 6),
                          ],
                          Text(time, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // title
                Text(title, style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),

                const SizedBox(height: 8),

                // message
                Text(message, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),

                const SizedBox(height: 10),

                // posted by
                Text('Posted by: $postedBy', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
              ],
            ),

            // decorative avatar top-right
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: CommonWidgets.borderColor),
                ),
                child: Icon(Icons.person, size: 16, color: CommonWidgets.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}