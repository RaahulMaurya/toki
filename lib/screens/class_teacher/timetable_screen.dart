// lib/screens/class_teacher/timetable_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({Key? key}) : super(key: key);

  @override
  _TimetableScreenState createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  int _currentIndex = 0;
  int _selectedDay = 0;

  final List<String> _days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];

  // Deterministic sample timetable for each day — edit freely
  final Map<String, List<Map<String, dynamic>>> _timetableData = {
    'Monday': [
      {'subject': 'Social Studies', 'teacher': 'Mr. Ravi Verma', 'startTime': '11:45 AM', 'endTime': '12:30 PM', 'type': 'class', 'isCurrent': false},
      {'subject': 'English', 'teacher': 'Mrs. Anita Desai', 'startTime': '10:15 AM', 'endTime': '11:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Break', 'teacher': '', 'startTime': '10:00 AM', 'endTime': '10:15 AM', 'type': 'break', 'isCurrent': false},
      {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'startTime': '09:15 AM', 'endTime': '10:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Hindi', 'teacher': 'Mrs. Lakshmi Devi', 'startTime': '11:00 AM', 'endTime': '11:45 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Mathematics', 'teacher': 'Miss Raghini Sharma', 'startTime': '08:30 AM', 'endTime': '09:15 AM', 'type': 'class', 'isCurrent': true}, // marked current for sample
      {'subject': 'Lunch Break', 'teacher': '', 'startTime': '12:30 PM', 'endTime': '01:15 PM', 'type': 'lunch', 'isCurrent': false},
      {'subject': 'Physical Education', 'teacher': 'Mr. Suresh Babu', 'startTime': '01:15 PM', 'endTime': '02:00 PM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Computer Science', 'teacher': 'Mrs. Priya Singh', 'startTime': '02:00 PM', 'endTime': '02:45 PM', 'type': 'class', 'isCurrent': false},
    ],
    'Tuesday': [
      {'subject': 'Mathematics', 'teacher': 'Miss Raghini Sharma', 'startTime': '08:30 AM', 'endTime': '09:15 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'startTime': '09:15 AM', 'endTime': '10:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'English', 'teacher': 'Mrs. Anita Desai', 'startTime': '10:15 AM', 'endTime': '11:00 AM', 'type': 'class', 'isCurrent': true},
      {'subject': 'Break', 'teacher': '', 'startTime': '10:00 AM', 'endTime': '10:15 AM', 'type': 'break', 'isCurrent': false},
      {'subject': 'Hindi', 'teacher': 'Mrs. Lakshmi Devi', 'startTime': '11:00 AM', 'endTime': '11:45 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Sports Day', 'teacher': 'Mr. Suresh Babu', 'startTime': '11:45 AM', 'endTime': '12:30 PM', 'type': 'class', 'isCurrent': false},
    ],
    'Wednesday': [
      {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'startTime': '09:15 AM', 'endTime': '10:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'English', 'teacher': 'Mrs. Anita Desai', 'startTime': '10:00 AM', 'endTime': '10:45 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Break', 'teacher': '', 'startTime': '10:45 AM', 'endTime': '11:00 AM', 'type': 'break', 'isCurrent': false},
      {'subject': 'Hindi', 'teacher': 'Mrs. Lakshmi Devi', 'startTime': '11:00 AM', 'endTime': '11:45 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Mathematics', 'teacher': 'Miss Raghini Sharma', 'startTime': '08:30 AM', 'endTime': '09:15 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Computer Science', 'teacher': 'Mrs. Priya Singh', 'startTime': '02:00 PM', 'endTime': '02:45 PM', 'type': 'class', 'isCurrent': false},
    ],
    'Thursday': [
      {'subject': 'Mathematics', 'teacher': 'Miss Raghini Sharma', 'startTime': '08:30 AM', 'endTime': '09:15 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'startTime': '09:15 AM', 'endTime': '10:00 AM', 'type': 'class', 'isCurrent': true},
      {'subject': 'English', 'teacher': 'Mrs. Anita Desai', 'startTime': '10:15 AM', 'endTime': '11:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Break', 'teacher': '', 'startTime': '10:00 AM', 'endTime': '10:15 AM', 'type': 'break', 'isCurrent': false},
      {'subject': 'Hindi', 'teacher': 'Mrs. Lakshmi Devi', 'startTime': '11:00 AM', 'endTime': '11:45 AM', 'type': 'class', 'isCurrent': false},
    ],
    'Friday': [
      {'subject': 'Computer Science', 'teacher': 'Mrs. Priya Singh', 'startTime': '02:00 PM', 'endTime': '02:45 PM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Physical Education', 'teacher': 'Mr. Suresh Babu', 'startTime': '01:15 PM', 'endTime': '02:00 PM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Lunch Break', 'teacher': '', 'startTime': '12:30 PM', 'endTime': '01:15 PM', 'type': 'lunch', 'isCurrent': false},
      {'subject': 'Mathematics', 'teacher': 'Miss Raghini Sharma', 'startTime': '08:30 AM', 'endTime': '09:15 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'startTime': '09:15 AM', 'endTime': '10:00 AM', 'type': 'class', 'isCurrent': false},
      {'subject': 'English', 'teacher': 'Mrs. Anita Desai', 'startTime': '10:15 AM', 'endTime': '11:00 AM', 'type': 'class', 'isCurrent': false},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final currentDay = _days[_selectedDay];
    final periods = _timetableData[currentDay] ?? [];

    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Top header (school header)
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              onLanguageToggle: () {
                // leave blank or wire if needed
              },
              selectedLanguage: 'తెలుగు',
              schoolInitial: 'A',
            ),

            // Gradient header with read-only card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(gradient: CommonWidgets.primaryGradient),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // back button
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), shape: BoxShape.circle),
                              child: const Icon(Icons.arrow_back, size: 20, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Class 8B Timetable', style: CommonWidgets.titleLarge(color: Colors.white).copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                      _buildReadOnlyCard(),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),

            // Day tabs
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_days.length, (index) {
                    final isSelected = index == _selectedDay;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDay = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: isSelected ? CommonWidgets.primaryColor : Colors.grey.shade200),
                            boxShadow: isSelected ? [BoxShadow(color: CommonWidgets.primaryColor.withOpacity(0.12), blurRadius: 8, offset: const Offset(0, 4))] : null,
                          ),
                          child: Text(
                            _days[index],
                            style: CommonWidgets.bodyMedium(color: isSelected ? CommonWidgets.primaryColor : CommonWidgets.textSecondary).copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Timetable list
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  children: [
                    // Period cards
                    ...periods.map((period) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildPeriodCard(period),
                    )),
                    // Today's events block (sample)
                    const SizedBox(height: 8),
                    _buildTodaysEventsSample(),
                    // Legend
                    const SizedBox(height: 18),
                    _buildLegendCard(),
                    const SizedBox(height: 24),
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

  Widget _buildReadOnlyCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A8A).withOpacity(0.82),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.transparent),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), shape: BoxShape.circle),
            child: const Icon(Icons.info_outline, size: 14, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Read-Only View', style: CommonWidgets.bodyMedium(color: Colors.white).copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 6),
                Text(
                  'Only the Principal can modify the timetable. Contact the Principal\'s office for any changes.',
                  style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.9)),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPeriodCard(Map<String, dynamic> period) {
    final bool isCurrent = period['isCurrent'] == true;
    final bool isBreak = period['type'] == 'break' || period['type'] == 'lunch';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrent ? CommonWidgets.primaryColor : CommonWidgets.borderColor,
          width: isCurrent ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top row: subject, now tag (if current), time
          Row(
            children: [
              Expanded(
                child: Text(period['subject'] as String, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600)),
              ),
              if (isCurrent) ...[
                CommonWidgets.badge(text: 'Now', backgroundColor: const Color(0xFFDCFCE7), textColor: CommonWidgets.successColor),
                const SizedBox(width: 8),
              ],
              Text('${period['startTime']} – ${period['endTime']}', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
            ],
          ),
          if (!isBreak) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(color: const Color(0xFFE0E7FF), shape: BoxShape.circle),
                  child: Center(
                    child: Text(
                      _teacherInitials(period['teacher'] as String),
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: CommonWidgets.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(period['teacher'] as String, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _teacherInitials(String name) {
    if (name.trim().isEmpty) return '';
    final parts = name.split(' ');
    final initials = parts.map((p) => p.isNotEmpty ? p[0] : '').take(2).join();
    return initials.toUpperCase();
  }

  Widget _buildTodaysEventsSample() {
    // sample "Today's Events" card as shown in images
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Today\'s Events', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: CommonWidgets.warningColor.withOpacity(0.08), borderRadius: BorderRadius.circular(10)),
                child: Icon(Icons.calendar_today, color: CommonWidgets.warningColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Parent-Teacher Meeting', style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text('Monthly parent-teacher meeting to discuss student progress', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('2:00 PM - 5:00 PM', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                        const SizedBox(width: 12),
                        Icon(Icons.location_on, size: 14, color: CommonWidgets.textSecondary),
                        const SizedBox(width: 4),
                        Text('Classroom 8B', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Note', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: CommonWidgets.borderColor),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _buildLegendRow('Current Period', CommonWidgets.primaryColor),
                const SizedBox(height: 10),
                _buildLegendRow('Regular Class', CommonWidgets.textSecondary),
                const SizedBox(height: 10),
                _buildLegendRow('Break / Lunch', CommonWidgets.warningColor),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendRow(String label, Color color) {
    return Row(
      children: [
        Container(width: 14, height: 14, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 12),
        Text(label, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
      ],
    );
  }
}