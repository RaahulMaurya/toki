// lib/screens/class_teacher/home_class_teacher.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class HomeClassTeacher extends StatefulWidget {
  const HomeClassTeacher({Key? key}) : super(key: key);

  @override
  _HomeClassTeacherState createState() => _HomeClassTeacherState();
}

class _HomeClassTeacherState extends State<HomeClassTeacher> {
  int _currentIndex = 0;
  bool _showCycloneAlert = true;

  // Sample / demo data
  final String teacherName = "Miss Raghini Sharma";
  final String className = "Class 8B";
  final String schoolName = "Aditya International School";

  final int totalStudents = 44;
  final double avgAttendance = 93.0;
  final double avgGrade = 76.0;

  final int presentStudents = 41;
  final int absentStudents = 3;

  final List<Map<String, dynamic>> timetable = [
    {'subject': 'Mathematics', 'teacher': 'Mr. Vijay Prasad', 'time': '10:00 AM - 10:45 AM', 'isCurrent': true},
    {'subject': 'Science', 'teacher': 'Ms. Priya Kumar', 'time': '10:45 AM - 11:30 AM', 'isCurrent': false},
    {'subject': 'English', 'teacher': 'Mrs. Anjali Mehta', 'time': '11:30 AM - 12:15 PM', 'isCurrent': false},
  ];

  final List<Map<String, dynamic>> approvals = [
    {'subject': 'Science', 'teacher': 'Mr. Vijay Prasad', 'count': 2},
    {'subject': 'English', 'teacher': 'Mrs. Anjali Mehta', 'count': 1},
    {'subject': 'Hindi', 'teacher': 'Ms. Sunita Rao', 'count': 1},
  ];

  final List<Map<String, dynamic>> tasks = [
    {'title': 'Upload Term 1 Grades', 'dueDate': 'Nov 15, 2025', 'status': 'Pending'},
    {'title': 'Parent-Teacher Meeting', 'dueDate': 'Nov 20, 2025 • 2:00 PM', 'status': 'Upcoming'},
  ];

  void _dismissCycloneAlert() {
    setState(() => _showCycloneAlert = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Top header (school + language)
            CommonWidgets.appHeader(
              schoolName: schoolName,
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: 'తెలుగు',
              onLanguageToggle: () {
                // implement language toggle if needed
              },
              schoolInitial: schoolName.isNotEmpty ? schoolName[0] : 'A',
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Teacher hero
                    CommonWidgets.teacherHeroSection(
                      day: 'Saturday',
                      date: 'November 9, 2025',
                      teacherName: teacherName,
                      designation: 'Class Teacher - $className',
                      schoolName: schoolName,
                      totalStudents: totalStudents,
                      avgAttendance: avgAttendance,
                      avgGrade: avgGrade,
                    ),

                    const SizedBox(height: 16),

                    // Alert banner
                    if (_showCycloneAlert) ...[
                      CommonWidgets.alertBanner(
                        title: 'Cyclone Alert - School Closed',
                        message: 'Due to severe weather conditions, school will remain closed until further notice.',
                        onDismiss: _dismissCycloneAlert,
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Attendance card
                    _buildAttendanceCard(),
                    const SizedBox(height: 16),

                    // Parent Tickets
                    _buildParentTicketsCard(),
                    const SizedBox(height: 16),

                    // Timetable
                    _buildTimetableCard(),
                    const SizedBox(height: 16),

                    // Approvals
                    _buildApprovalsCard(),
                    const SizedBox(height: 16),

                    // Tasks & Events
                    _buildTasksCard(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom nav for class teacher (uses common widgets)
      bottomNavigationBar: CommonWidgets.buildClassTeacherBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          // hook navigation for class teacher tabs here if needed
        },
      ),
    );
  }

  Widget _buildAttendanceCard() {
    return CommonWidgets.card(
      child: Column(
        children: [
          CommonWidgets.cardHeader(
            icon: Icons.calendar_today,
            title: 'Attendance',
            trailing: CommonWidgets.badge(
              text: 'Today',
              backgroundColor: const Color(0xFFE8F5E8),
              textColor: CommonWidgets.successColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAttendanceStat('$presentStudents', 'Present', CommonWidgets.successColor),
              _buildAttendanceStat('$absentStudents', 'Absent', CommonWidgets.errorColor),
              _buildAttendanceStat('${avgAttendance.toInt()}%', 'Rate', CommonWidgets.textPrimary),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              // TODO: navigate to analytics
            },
            child: CommonWidgets.cardFooter('View Analytics'),
          ),
        ],
      ),
    );
  }

  Widget _buildParentTicketsCard() {
    return CommonWidgets.card(
      child: Column(
        children: [
          CommonWidgets.cardHeader(
            icon: Icons.confirmation_num,
            title: 'Parent Tickets',
            trailing: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: CommonWidgets.errorColor, shape: BoxShape.circle),
              child: Center(
                child: Text('5', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildTicketRow('Open Tickets', 3, const Color(0xFFFFECEC), const Color(0xFFC23030)),
          const SizedBox(height: 8),
          _buildTicketRow('Resolved', 2, const Color(0xFFE8F5E8), const Color(0xFF00A86B)),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              // TODO: go to tickets list
            },
            child: CommonWidgets.cardFooter('View All Tickets'),
          ),
        ],
      ),
    );
  }

  Widget _buildTimetableCard() {
    return CommonWidgets.card(
      child: Column(
        children: [
          CommonWidgets.cardHeader(
            icon: Icons.schedule,
            title: 'Today\'s Timetable',
            trailing: CommonWidgets.badge(
              text: 'Saturday',
              backgroundColor: const Color(0xFFE0E7FF),
              textColor: CommonWidgets.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          ...timetable.map((period) {
            if (period['isCurrent'] == true) return _buildCurrentPeriod(period);
            return _buildTimetableRow(period);
          }).toList(),
          const SizedBox(height: 16),
          GestureDetector(
              onTap: () {
                // TODO: view full schedule
              },
              child: CommonWidgets.cardFooter('View Full Schedule')
          ),
        ],
      ),
    );
  }

  Widget _buildApprovalsCard() {
    return CommonWidgets.card(
      child: Column(
        children: [
          CommonWidgets.cardHeader(
            icon: Icons.star_border,
            title: 'Approvals',
            trailing: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(color: Color(0xFFFF9800), shape: BoxShape.circle),
              child: const Center(child: Text('4', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
            ),
          ),
          const SizedBox(height: 16),
          ...approvals.map((a) => _buildApprovalRow(a)).toList(),
          const SizedBox(height: 16),
          GestureDetector(
              onTap: () {
                // TODO: review approvals list
              },
              child: CommonWidgets.cardFooter('Review All')
          ),
        ],
      ),
    );
  }

  Widget _buildTasksCard() {
    return CommonWidgets.card(
      child: Column(
        children: [
          CommonWidgets.cardHeader(icon: Icons.check_box_outlined, title: 'Tasks & Events'),
          const SizedBox(height: 16),
          ...tasks.map((t) => _buildTaskRow(t)).toList(),
          const SizedBox(height: 16),
          CommonWidgets.actionButton(
            text: 'Add Task for Teachers',
            onPressed: () {
              // TODO: navigate to create task screen
            },
            isPrimary: false,
          ),
        ],
      ),
    );
  }

  // helpers
  Widget _buildAttendanceStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
      ],
    );
  }

  Widget _buildTicketRow(String label, int count, Color bgColor, Color textColor) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Text(label, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
          const Spacer(),
          CommonWidgets.badge(
              text: '$count',
              backgroundColor: textColor,
              textColor: Colors.white
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPeriod(Map<String, dynamic> p) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E7FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CommonWidgets.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Current Period', style: CommonWidgets.bodySmall(color: CommonWidgets.primaryColor)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(p['subject'], style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
              Text(p['time'], style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimetableRow(Map<String, dynamic> p) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: CommonWidgets.borderColor, width: 1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p['subject'], style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(p['teacher'], style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
              ]
          ),
          Text(p['time'], style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildApprovalRow(Map<String, dynamic> approval) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(approval['subject'], style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
                Text(approval['teacher'], style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
              ]
          ),
          const Spacer(),
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(color: Color(0xFFFF9800), shape: BoxShape.circle),
            child: Center(child: Text('${approval['count']}', style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold))),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskRow(Map<String, dynamic> task) {
    final bool isPending = (task['status'] == 'Pending');
    final Color statusColor = isPending ? const Color(0xFFFF9800) : CommonWidgets.primaryColor;
    final Color statusBg = isPending ? const Color(0xFFFFF3E0) : const Color(0xFFE0E7FF);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: CommonWidgets.borderColor, width: 1))),
      child: Row(
        children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task['title'], style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 4),
                    Text('Due: ${task['dueDate']}', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                  ]
              )
          ),
          CommonWidgets.badge(
              text: task['status'],
              backgroundColor: statusBg,
              textColor: statusColor
          ),
        ],
      ),
    );
  }
}