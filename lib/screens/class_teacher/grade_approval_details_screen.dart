// lib/screens/class_teacher/grade_approval_details_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class GradeApprovalDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> approval;

  const GradeApprovalDetailsScreen({Key? key, required this.approval}) : super(key: key);

  @override
  _GradeApprovalDetailsScreenState createState() => _GradeApprovalDetailsScreenState();
}

class _GradeApprovalDetailsScreenState extends State<GradeApprovalDetailsScreen> {
  int _currentIndex = 2;
  final TextEditingController _commentController = TextEditingController();

  // Sample student data
  final List<Map<String, dynamic>> _students = [
    {'name': 'Rajesh Singh', 'rollNo': '15', 'marks': 42, 'totalMarks': 50, 'grade': 'A'},
    {'name': 'Priya Sharma', 'rollNo': '23', 'marks': 39, 'totalMarks': 50, 'grade': 'B+'},
    {'name': 'Anil Kumar', 'rollNo': '08', 'marks': 45, 'totalMarks': 50, 'grade': 'A+'},
    {'name': 'Meera Patel', 'rollNo': '31', 'marks': 37, 'totalMarks': 50, 'grade': 'B'},
    {'name': 'Vikram Joshi', 'rollNo': '42', 'marks': 41, 'totalMarks': 50, 'grade': 'A'},
  ];

  Color _getGradeColor(String grade) {
    if (grade.contains('A')) return const Color(0xFF22C55E);
    if (grade.contains('B')) return const Color(0xFFF59E0B);
    if (grade.contains('C')) return const Color(0xFFEF4444);
    return const Color(0xFF6B7280);
  }

  Color _getGradeBackgroundColor(String grade) {
    if (grade.contains('A')) return const Color(0xFFDCFCE7);
    if (grade.contains('B')) return const Color(0xFFFEF3C7);
    if (grade.contains('C')) return const Color(0xFFFEE2E2);
    return const Color(0xFFF3F4F6);
  }

  void _approveGrades() {
    // Handle approve action
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Grades approved successfully')),
    );
  }

  void _requestChanges() {
    // Handle request changes action
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Changes requested')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      body: Column(
        children: [
          // School Header
          _buildSchoolHeader(),

          // Section Title
          _buildSectionTitle(),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // Grade Summary Card
                  _buildGradeSummaryCard(),
                  const SizedBox(height: 20),

                  // Student Grades List
                  _buildStudentGradesList(),

                  // Add Comment Section
                  const SizedBox(height: 20),
                  _buildCommentSection(),

                  // Action Buttons
                  const SizedBox(height: 20),
                  _buildActionButtons(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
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

  Widget _buildSchoolHeader() {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: CommonWidgets.primaryColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'A',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Aditya International School', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
              SizedBox(height: 2),
              Text('Powered by Toki Tech', style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFFFF3E8), borderRadius: BorderRadius.circular(20)),
            child: const Text('తెలుగు', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFFFF9800))),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1))),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: const Color(0xFFF3F4F6), shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back, size: 18, color: Color(0xFF374151)),
            ),
          ),
          const SizedBox(width: 16),
          const Text('Grade Approval Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
        ],
      ),
    );
  }

  Widget _buildGradeSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: Offset(0, 2))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Expanded(
                child: Text(widget.approval['subject'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(12)),
                child: Text(widget.approval['status'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFFF59E0B))),
              ),
            ],
          ),

          // Details Section
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.approval['title'], style: const TextStyle(fontSize: 13, color: Color(0xFF4B5563))),
              const SizedBox(height: 4),
              Text('Teacher: ${widget.approval['teacher']}', style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
              const SizedBox(height: 4),
              Text('Submitted: ${widget.approval['date']}', style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            ],
          ),

          // Stats Row
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Total Students', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                  const SizedBox(height: 4),
                  Text('${widget.approval['students']}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                ]),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Average Score', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                  const SizedBox(height: 4),
                  Text('${widget.approval['averageScore']}%', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFFF9800))),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStudentGradesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const Text('Student Grades (Top 5)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
        const SizedBox(height: 12),
        ..._students.map((student) => _buildStudentCard(student)).toList(),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () {
            // Handle view all students
          },
          child: Center(
            child: Text('View All ${widget.approval['students']} Students', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2563EB))),
          ),
        ),
      ],
    );
  }

  Widget _buildStudentCard(Map<String, dynamic> student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          // Student Info
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(student['name'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
              const SizedBox(height: 2),
              Text('Roll No: ${student['rollNo']}', style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            ]),
          ),

          // Marks and Grade
          Row(
            children: [
              Text('${student['marks']}/${student['totalMarks']}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: _getGradeBackgroundColor(student['grade']), borderRadius: BorderRadius.circular(8)),
                child: Text('Grade ${student['grade']}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: _getGradeColor(student['grade']))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Add Comment (Optional)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
        const SizedBox(height: 8),
        Container(
          height: 140,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(16)),
          child: TextField(
            controller: _commentController,
            maxLines: null,
            expands: true,
            decoration: const InputDecoration(border: InputBorder.none, hintText: 'Type your comments here...', hintStyle: TextStyle(fontSize: 13, color: Color(0xFF9CA3AF))),
            style: const TextStyle(fontSize: 13, color: Color(0xFF374151)),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(text: 'Approve Grades', isPrimary: true, onPressed: _approveGrades),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(text: 'Request Changes', isPrimary: false, onPressed: _requestChanges),
        ),
      ],
    );
  }

  Widget _buildActionButton({required String text, required bool isPrimary, required VoidCallback onPressed}) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFF22C55E) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : const Color(0xFF2563EB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: isPrimary ? BorderSide.none : const BorderSide(color: Color(0xFF2563EB), width: 1.5),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
