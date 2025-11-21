// lib/screens/class_teacher/approvals_list_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import 'grade_approval_details_screen.dart'; // <- import details screen

class ApprovalsListScreen extends StatefulWidget {
  const ApprovalsListScreen({Key? key}) : super(key: key);

  @override
  _ApprovalsListScreenState createState() => _ApprovalsListScreenState();
}

class _ApprovalsListScreenState extends State<ApprovalsListScreen> {
  int _currentIndex = 2;

  // Sample approvals data
  final List<Map<String, dynamic>> _approvals = [
    {
      'subject': 'Science',
      'title': 'Mid-term Examination',
      'teacher': 'Mr. Vijay Prasad',
      'students': 44,
      'averageScore': 78.5,
      'date': 'Nov 7, 2025',
      'status': 'Pending',
    },
    {
      'subject': 'English',
      'title': 'Unit Test - Literature',
      'teacher': 'Mrs. Anjali Mehta',
      'students': 44,
      'averageScore': 82.3,
      'date': 'Nov 6, 2025',
      'status': 'Pending',
    },
    {
      'subject': 'Mathematics',
      'title': 'Algebra Assessment',
      'teacher': 'Miss Raghini Sharma',
      'students': 44,
      'averageScore': 75.8,
      'date': 'Nov 5, 2025',
      'status': 'Approved',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final pendingCount = _approvals.where((a) => a['status'] == 'Pending').length;
    final approvedCount = _approvals.where((a) => a['status'] == 'Approved').length;

    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // School Header
            CommonWidgets.appHeader(
              onLanguageToggle: () {
                // Handle language toggle if needed
              },
            ),

            // Gradient Header
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: CommonWidgets.approvalsGradient,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(Icons.arrow_back, size: 20, color: CommonWidgets.textPrimary),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'Approvals',
                        style: CommonWidgets.titleLarge(color: Colors.white).copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // Summary Statistics
                    Container(
                      margin: const EdgeInsets.only(top: -40),
                      child: Row(
                        children: [
                          _buildStatBox('$pendingCount', 'Pending'),
                          const SizedBox(width: 12),
                          _buildStatBox('$approvedCount', 'Approved'),
                          const SizedBox(width: 12),
                          _buildStatBox('1', 'Revisions'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Approvals List
                    ..._approvals.map((approval) => _buildApprovalCard(approval)).toList(),

                    // CTA Button
                    const SizedBox(height: 20),
                    CommonWidgets.actionButton(
                      text: 'View Approval History',
                      onPressed: () {},
                      isPrimary: false,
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
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildStatBox(String count, String label) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.8)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApprovalCard(Map<String, dynamic> approval) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            children: [
              Text(
                approval['subject'],
                style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              CommonWidgets.badge(
                text: approval['status'],
                backgroundColor: const Color(0xFFFEF3C7),
                textColor: CommonWidgets.warningColor,
              ),
            ],
          ),

          // Title
          const SizedBox(height: 8),
          Text(
            approval['title'],
            style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
          ),

          // Teacher Name
          const SizedBox(height: 4),
          Text(
            approval['teacher'],
            style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
          ),

          // Stats Row
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Students', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 4),
                    Text(
                      '${approval['students']}',
                      style: CommonWidgets.bodyMedium(color: CommonWidgets.primaryColor).copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Average Score', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 4),
                    Text(
                      '${approval['averageScore']}%',
                      style: CommonWidgets.bodyMedium(color: CommonWidgets.warningColor).copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Date', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 4),
                    Text(
                      approval['date'],
                      style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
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
}