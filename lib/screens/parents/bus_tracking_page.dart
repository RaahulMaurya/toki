// lib/screens/parents/bus_tracking_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class BusTrackingPage extends StatefulWidget {
  const BusTrackingPage({Key? key}) : super(key: key);

  @override
  _BusTrackingPageState createState() => _BusTrackingPageState();
}

class _BusTrackingPageState extends State<BusTrackingPage> with SingleTickerProviderStateMixin {
  String _selectedLanguage = 'తెలుగు';
  late TabController _tabController;
  int _currentIndex = 1; // Bus tab is active

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
        Navigator.pushReplacementNamed(context, ParentsRoutes.home);
        break;
      case 1:
      // Already on bus page
        break;
      case 2:
        Navigator.pushReplacementNamed(context, ParentsRoutes.tickets);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, ParentsRoutes.moreOptions);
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
            // Top App Header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
            ),

            Expanded(
              child: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    // Main Header Block
                    SliverToBoxAdapter(
                      child: _buildOrangeHeader(),
                    ),

                    // Tab Switcher
                    SliverToBoxAdapter(
                      child: _buildTabSwitcher(),
                    ),
                  ];
                },
                body: TabBarView(
                  controller: _tabController,
                  children: [
                    // Live Tracking Tab
                    _buildLiveTrackingTab(),
                    // Trip History Tab
                    _buildTripHistoryTab(),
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

  Widget _buildOrangeHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: CommonWidgets.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          // Back Button Row
          Row(
            children: [
              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_back, color: CommonWidgets.primaryColor),
                ),
              ),
              Spacer(),
            ],
          ),
          SizedBox(height: 16),

          // Section Title
          Row(
            children: [
              Text(
                'Bus Tracking',
                style: CommonWidgets.headlineMedium(color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Bus Summary Card
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFE55A28),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                // Top Row - Status Indicator
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: CommonWidgets.successColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Live Tracking',
                      style: CommonWidgets.bodyMedium(color: Colors.white).copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),

                // Bus Route Line
                Text(
                  'Bus Route 5',
                  style: CommonWidgets.titleMedium(color: Colors.white).copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'KA-01-AB-1234 • Mr. Ramesh',
                  style: CommonWidgets.bodyMedium(color: Colors.white.withOpacity(0.8)),
                ),
                SizedBox(height: 16),

                // Information Grid
                Row(
                  children: [
                    // Left Column - Labels
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('Current Location', Colors.white.withOpacity(0.7)),
                          SizedBox(height: 8),
                          _buildInfoRow('Estimated Time', Colors.white.withOpacity(0.7)),
                          SizedBox(height: 8),
                          _buildInfoRow('Next Stop', Colors.white.withOpacity(0.7)),
                        ],
                      ),
                    ),
                    // Right Column - Values
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('Sector 12 Main Road', Colors.white),
                          SizedBox(height: 8),
                          _buildInfoRow('15 minutes', Colors.white),
                          SizedBox(height: 8),
                          _buildInfoRow('Sector 13 Circle', Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String text, Color color) {
    return Text(
      text,
      style: CommonWidgets.bodyMedium(color: color).copyWith(
        fontWeight: color == Colors.white ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildTabSwitcher() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(25),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: CommonWidgets.primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: CommonWidgets.textSecondary,
        labelStyle: CommonWidgets.bodyMedium().copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: CommonWidgets.bodyMedium(),
        tabs: [
          Tab(text: 'Live Tracking'),
          Tab(text: 'Trip History'),
        ],
      ),
    );
  }

  Widget _buildLiveTrackingTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Live Map View Card
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: CommonWidgets.borderColor),
            ),
            child: Container(
              height: 200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_on,
                    size: 48,
                    color: CommonWidgets.textSecondary,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Live Map View',
                    style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary).copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '(Map integration coming soon)',
                    style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // Description Text
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Track your child\'s bus in real-time',
              textAlign: TextAlign.center,
              style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary),
            ),
          ),
          SizedBox(height: 16),

          // Route Stops List
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: CommonWidgets.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Route Stops',
                  style: CommonWidgets.titleLarge(),
                ),
                SizedBox(height: 16),
                _buildStopItem('School Gate', '7:30 AM', 'completed'),
                _buildStopItem('Sector 10 Square', '7:35 AM', 'completed'),
                _buildStopItem('Sector 11 Park', '7:42 AM', 'completed'),
                _buildStopItem('Sector 12 Main Road', '7:50 AM', 'current'),
                _buildStopItem('Sector 13 Circle', '8:00 AM', 'upcoming'),
                _buildStopItem('Sector 14 Market', '8:05 AM', 'upcoming'),
                _buildStopItem('School', '8:15 AM', 'upcoming'),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStopItem(String stopName, String time, String status) {
    Color iconColor = CommonWidgets.textSecondary;
    Color backgroundColor = CommonWidgets.textSecondary.withOpacity(0.1);
    String tagText = '';
    Color tagColor = Colors.transparent;
    Color tagBackgroundColor = Colors.transparent;

    switch (status) {
      case 'completed':
        iconColor = CommonWidgets.successColor;
        backgroundColor = CommonWidgets.successColor.withOpacity(0.1);
        tagText = 'Reached';
        tagColor = CommonWidgets.successColor;
        tagBackgroundColor = CommonWidgets.successColor.withOpacity(0.1);
        break;
      case 'current':
        iconColor = CommonWidgets.primaryColor;
        backgroundColor = CommonWidgets.primaryColor.withOpacity(0.1);
        tagText = 'Current';
        tagColor = CommonWidgets.primaryColor;
        tagBackgroundColor = CommonWidgets.primaryColor.withOpacity(0.1);
        break;
      case 'upcoming':
        iconColor = CommonWidgets.textSecondary;
        backgroundColor = CommonWidgets.textSecondary.withOpacity(0.1);
        tagText = '';
        break;
    }

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Row(
        children: [
          // Stop Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              status == 'completed' ? Icons.check : Icons.location_on,
              color: iconColor,
              size: 20,
            ),
          ),
          SizedBox(width: 12),

          // Stop Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stopName,
                  style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  time,
                  style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                ),
              ],
            ),
          ),

          // Special Tag
          if (tagText.isNotEmpty)
            CommonWidgets.badge(
              text: tagText,
              backgroundColor: tagBackgroundColor,
              textColor: tagColor,
            ),
        ],
      ),
    );
  }

  Widget _buildTripHistoryTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: CommonWidgets.borderColor),
            ),
            child: Text(
              'Previous Trips',
              style: CommonWidgets.titleLarge(),
            ),
          ),
          SizedBox(height: 16),

          // Trip History Cards
          _buildTripHistoryCard(
            type: 'Pickup',
            date: 'Nov 9, 2025',
            timeRange: '7:30 AM – 8:15 AM',
            isCompleted: true,
          ),
          _buildTripHistoryCard(
            type: 'Drop',
            date: 'Nov 9, 2025',
            timeRange: '3:00 PM – 3:45 PM',
            isCompleted: true,
          ),
          _buildTripHistoryCard(
            type: 'Pickup',
            date: 'Nov 8, 2025',
            timeRange: '7:30 AM – 8:20 AM',
            isCompleted: true,
          ),
          _buildTripHistoryCard(
            type: 'Drop',
            date: 'Nov 8, 2025',
            timeRange: '3:00 PM – 3:50 PM',
            isCompleted: true,
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTripHistoryCard({
    required String type,
    required String date,
    required String timeRange,
    required bool isCompleted,
  }) {
    Color typeColor = type == 'Pickup' ? CommonWidgets.infoColor : CommonWidgets.successColor;
    Color typeBackground = type == 'Pickup' ? CommonWidgets.infoColor.withOpacity(0.1) : CommonWidgets.successColor.withOpacity(0.1);

    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Top Row (Trip Tags)
          Row(
            children: [
              // Type Tag
              CommonWidgets.badge(
                text: type,
                backgroundColor: typeBackground,
                textColor: typeColor,
                horizontalPadding: 10,
                verticalPadding: 6,
              ),
              SizedBox(width: 8),
              // Completed Tag
              CommonWidgets.badge(
                text: 'Completed',
                backgroundColor: CommonWidgets.successColor.withOpacity(0.1),
                textColor: CommonWidgets.successColor,
                horizontalPadding: 10,
                verticalPadding: 6,
              ),
            ],
          ),
          SizedBox(height: 12),

          // Trip Date
          Text(
            date,
            style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary).copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),

          // Trip Time Range
          Text(
            timeRange,
            style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary),
          ),
          SizedBox(height: 12),

          // Bus Details
          Text(
            'KA-01-AB-1234 • Mr. Ramesh',
            style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
          ),
        ],
      ),
    );
  }
}