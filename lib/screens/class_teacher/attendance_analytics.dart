// lib/screens/class_teacher/attendance_analytics.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class AttendanceAnalyticsPage extends StatefulWidget {
  const AttendanceAnalyticsPage({Key? key}) : super(key: key);

  @override
  _AttendanceAnalyticsPageState createState() => _AttendanceAnalyticsPageState();
}

class _AttendanceAnalyticsPageState extends State<AttendanceAnalyticsPage> {
  int _currentIndex = 0;
  int _selectedTab = 0;
  bool _comparisonEnabled = false;

  final List<String> _tabs = ['Daily', 'Weekly', 'Monthly', 'Yearly'];

  // Sample data
  final List<Map<String, dynamic>> _dailyData = [
    {'date': 'Nov 9', 'percentage': 93.2, 'present': 41, 'absent': 3, 'total': 44},
    {'date': 'Nov 8', 'percentage': 95.5, 'present': 42, 'absent': 2, 'total': 44},
    {'date': 'Nov 7', 'percentage': 90.9, 'present': 40, 'absent': 4, 'total': 44},
    {'date': 'Nov 6', 'percentage': 97.7, 'present': 43, 'absent': 1, 'total': 44},
    {'date': 'Nov 5', 'percentage': 93.2, 'present': 41, 'absent': 3, 'total': 44},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: 'తెలుగు',
              onLanguageToggle: () {
                // toggle language if you want
              },
            ),

            // Analytics top area (green hero)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: CommonWidgets.teacherGradient,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // back button row
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back, size: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Attendance Analytics', style: CommonWidgets.headlineLarge(color: Colors.white)),
                  const SizedBox(height: 14),

                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatColumn('93.5%', 'Avg Rate', Colors.white),
                      _buildStatColumn('41', 'Avg Present', Colors.white),
                      _buildStatColumn('44', 'Total Students', Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // segmented tabs (Daily/Weekly/..)
                    CommonWidgets.segmentedTabs(
                      tabs: _tabs,
                      selectedIndex: _selectedTab,
                      onTap: (i) => setState(() => _selectedTab = i),
                    ),

                    const SizedBox(height: 14),

                    // Comparison toggle (card)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.analytics_outlined, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Comparison Analytics',
                              style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                          // custom looking switch (default Switch is fine)
                          Switch(
                            value: _comparisonEnabled,
                            onChanged: (val) => setState(() => _comparisonEnabled = val),
                            activeColor: CommonWidgets.primaryColor,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Daily Records
                    Column(
                      children: _dailyData.map((day) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildAttendanceDayCard(
                            date: day['date'] as String,
                            percentage: (day['percentage'] as num).toDouble(),
                            present: day['present'] as int,
                            absent: day['absent'] as int,
                            total: day['total'] as int,
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),

                    // Period Comparison (shows only when comparison toggled on)
                    if (_comparisonEnabled) ...[
                      _buildPeriodComparison(),
                      const SizedBox(height: 18),
                    ],

                    // Action buttons: Download (filled) + Share (outlined)
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // download pdf action
                        },
                        icon: const Icon(Icons.download, size: 18),
                        label: const Text('Download Report (PDF)'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CommonWidgets.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          elevation: 4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // share action
                        },
                        icon: const Icon(Icons.share, size: 18),
                        label: const Text('Share'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: CommonWidgets.primaryColor,
                          side: BorderSide(color: CommonWidgets.primaryColor.withOpacity(0.15)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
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

      bottomNavigationBar: CommonWidgets.buildClassTeacherBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }

  Widget _buildStatColumn(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 6),
        Text(label, style: CommonWidgets.bodySmall(color: color.withOpacity(0.9))),
      ],
    );
  }

  Widget _buildAttendanceDayCard({
    required String date,
    required double percentage,
    required int present,
    required int absent,
    required int total,
  }) {
    Color getPercentageColor(double p) {
      if (p >= 97) return CommonWidgets.successColor;
      if (p >= 95) return CommonWidgets.successColor;
      if (p >= 90) return CommonWidgets.primaryColor;
      if (p >= 85) return CommonWidgets.warningColor;
      return CommonWidgets.errorColor;
    }

    final percentageColor = getPercentageColor(percentage);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(date, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600)),
              CommonWidgets.badge(
                text: '${percentage.toStringAsFixed(1)}%',
                backgroundColor: percentageColor.withOpacity(0.08),
                textColor: percentageColor,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDayStat('$present', 'Present', CommonWidgets.successColor),
              _buildDayStat('$absent', 'Absent', CommonWidgets.errorColor),
              _buildDayStat('$total', 'Total', CommonWidgets.textPrimary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 6),
        Text(label, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
      ],
    );
  }

  Widget _buildPeriodComparison() {
    // Example content, tweak numbers or design as needed
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Period Comparison', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
          const SizedBox(height: 12),
          _buildComparisonRow('This Week vs Last Week', 'Last: 90.9%', 'This: 93.5%', '+2.6%'),
          const SizedBox(height: 12),
          _buildComparisonRow('This Month vs Last Month', 'Oct: 90.9%', 'Nov: 93.5%', '+2.6%'),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String label, String left, String right, String delta) {
    final deltaIsPositive = delta.startsWith('+');
    final deltaColor = deltaIsPositive ? CommonWidgets.successColor : CommonWidgets.errorColor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(left, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(value: 0.909, backgroundColor: Colors.grey[200], color: CommonWidgets.primaryColor),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(right, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(value: 0.935, backgroundColor: Colors.grey[200], color: CommonWidgets.successColor),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: deltaColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                delta,
                style: TextStyle(color: deltaColor, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}