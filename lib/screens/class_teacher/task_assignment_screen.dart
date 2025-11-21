// lib/screens/class_teacher/task_assignment_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class TaskAssignmentScreen extends StatefulWidget {
  const TaskAssignmentScreen({Key? key}) : super(key: key);

  @override
  _TaskAssignmentScreenState createState() => _TaskAssignmentScreenState();
}

class _TaskAssignmentScreenState extends State<TaskAssignmentScreen> {
  int _currentIndex = 2;
  int _selectedFilter = 0;

  final List<String> _filters = ['All (5)', 'Pending (2)', 'In Progress (2)', 'Completed (1)'];

  // Sample task data
  final List<Map<String, dynamic>> _tasks = [
    {
      'id': '1',
      'title': 'Upload Term 1 Grades',
      'teacher': 'Mr. Vijay Prasad',
      'subject': 'Science',
      'status': 'Pending',
      'priority': 'High',
      'dueDate': 'Nov 15, 2025',
    },
    {
      'id': '2',
      'title': 'Prepare Lesson Plans for Next Week',
      'teacher': 'Mrs. Anjali Mehta',
      'subject': 'English',
      'status': 'In Progress',
      'priority': 'Medium',
      'dueDate': 'Nov 12, 2025',
    },
    {
      'id': '3',
      'title': 'Review Student Projects',
      'teacher': 'Miss Raghini Sharma',
      'subject': 'Mathematics',
      'status': 'Pending',
      'priority': 'High',
      'dueDate': 'Nov 18, 2025',
    },
    {
      'id': '4',
      'title': 'Sports Day Preparation',
      'teacher': 'Mr. Suresh Babu',
      'subject': 'Physical Education',
      'status': 'In Progress',
      'priority': 'Medium',
      'dueDate': 'Nov 18, 2025',
    },
    {
      'id': '5',
      'title': 'Science Fair Project Review',
      'teacher': 'Mr. Vijay Prasad',
      'subject': 'Science',
      'status': 'Completed',
      'priority': 'Low',
      'dueDate': 'Nov 10, 2025',
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return CommonWidgets.warningColor;
      case 'In Progress':
        return CommonWidgets.primaryColor;
      case 'Completed':
        return CommonWidgets.successColor;
      default:
        return CommonWidgets.textSecondary;
    }
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status) {
      case 'Pending':
        return Color(0xFFFFF6D9);
      case 'In Progress':
        return Color(0xFFE8F0FF);
      case 'Completed':
        return Color(0xFFE5F9E7);
      default:
        return Color(0xFFF3F4F6);
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return CommonWidgets.errorColor;
      case 'Medium':
        return CommonWidgets.warningColor;
      case 'Low':
        return CommonWidgets.successColor;
      default:
        return CommonWidgets.textSecondary;
    }
  }

  Color _getPriorityBackgroundColor(String priority) {
    switch (priority) {
      case 'High':
        return Color(0xFFFFE6E6);
      case 'Medium':
        return Color(0xFFFFF1D6);
      case 'Low':
        return Color(0xFFE5F9E7);
      default:
        return Color(0xFFF3F4F6);
    }
  }

  List<Map<String, dynamic>> _filteredTasks() {
    if (_selectedFilter == 0) return _tasks;
    String filterStatus;
    if (_selectedFilter == 1) filterStatus = 'Pending';
    else if (_selectedFilter == 2) filterStatus = 'In Progress';
    else filterStatus = 'Completed';
    return _tasks.where((t) => t['status'] == filterStatus).toList();
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = _tasks.where((t) => t['status'] == 'Pending').length;
    final inProgressCount = _tasks.where((t) => t['status'] == 'In Progress').length;
    final completedCount = _tasks.where((t) => t['status'] == 'Completed').length;

    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              onLanguageToggle: () {},
            ),

            // Gradient page header with stats
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(gradient: CommonWidgets.primaryGradient),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(height: 16),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: Icon(Icons.arrow_back, size: 20, color: CommonWidgets.textPrimary),
                      ),
                    ),
                    SizedBox(width: 12),
                    Text('Task Assignment',
                        style: CommonWidgets.titleLarge(color: Colors.white).copyWith(fontWeight: FontWeight.w500)),
                  ],
                ),
                SizedBox(height: 18),
                Row(children: [
                  _buildStatTile('$pendingCount', 'Pending'),
                  SizedBox(width: 8),
                  _buildStatTile('$inProgressCount', 'In Progress'),
                  SizedBox(width: 8),
                  _buildStatTile('$completedCount', 'Completed'),
                ]),
              ]),
            ),

            // Filters row
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_filters.length, (index) {
                    final isSelected = index == _selectedFilter;
                    return Container(
                      margin: EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _selectedFilter = index);
                        },
                        child: CommonWidgets.badge(
                          text: _filters[index],
                          backgroundColor: isSelected ? CommonWidgets.primaryColor : Color(0xFFECF2FF),
                          textColor: isSelected ? Colors.white : CommonWidgets.textSecondary,
                          horizontalPadding: 16,
                          verticalPadding: 8,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Task list
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: _filteredTasks().length,
                itemBuilder: (context, idx) {
                  final task = _filteredTasks()[idx];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(task['title'],
                              style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis),
                          SizedBox(height: 6),
                          Text('${task['teacher']} · ${task['subject']}', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                          SizedBox(height: 10),
                          Row(children: [
                            CommonWidgets.badge(
                              text: task['status'],
                              backgroundColor: _getStatusBackgroundColor(task['status']),
                              textColor: _getStatusColor(task['status']),
                            ),
                            SizedBox(width: 8),
                            CommonWidgets.badge(
                              text: task['priority'],
                              backgroundColor: _getPriorityBackgroundColor(task['priority']),
                              textColor: _getPriorityColor(task['priority']),
                            ),
                          ]),
                          SizedBox(height: 10),
                          Row(children: [
                            Icon(Icons.calendar_today, size: 16, color: CommonWidgets.textSecondary),
                            SizedBox(width: 6),
                            Text('Due: ${task['dueDate']}', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                          ]),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Bottom area: Create button + bottom nav
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: CommonWidgets.actionButton(
              text: '+ Create New Task',
              icon: Icons.add,
              onPressed: () {
                Navigator.pushNamed(context, '/class-teacher/create-new-task');
              },
              isPrimary: true,
            ),
          ),
          CommonWidgets.buildClassTeacherBottomNavigation(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() => _currentIndex = index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatTile(String count, String label) {
    return Expanded(
      child: Container(
        height: 70,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(color: Color(0xFF3F8BFF), borderRadius: BorderRadius.circular(12)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(count, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: 4),
          Text(label, style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.9))),
        ]),
      ),
    );
  }
}