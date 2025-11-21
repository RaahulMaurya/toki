import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class CreateNewTaskScreen extends StatefulWidget {
  const CreateNewTaskScreen({Key? key}) : super(key: key);

  @override
  _CreateNewTaskScreenState createState() => _CreateNewTaskScreenState();
}

class _CreateNewTaskScreenState extends State<CreateNewTaskScreen> {
  int _currentIndex = 2;
  int _selectedPriority = 1; // Medium
  int? _selectedTeacherIndex;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final List<Map<String, dynamic>> _teachers = [
    {'name': 'Mr. Vijay Prasad', 'subject': 'Science'},
    {'name': 'Mrs. Anjali Mehta', 'subject': 'English'},
    {'name': 'Miss Raghini Sharma', 'subject': 'Mathematics'},
    {'name': 'Mr. Ravi Verma', 'subject': 'Social Studies'},
    {'name': 'Ms. Sunita Rao', 'subject': 'Hindi'},
    {'name': 'Mr. Suresh Babu', 'subject': 'Physical Education'},
    {'name': 'Mrs. Meera Nair', 'subject': 'Art & Craft'},
  ];

  final List<String> _priorities = ['High', 'Medium', 'Low'];

  void _assignTask() {
    if (_titleController.text.trim().isEmpty || _selectedTeacherIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please provide title and select a teacher')));
      return;
    }

    // In a real app you'd call an API here. For now show success and pop.
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Task assigned successfully')));
    Navigator.pop(context); // returns to task list; you can pass result if needed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(children: [
        _buildSchoolHeader(),
        _buildPageTitleBar(),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              SizedBox(height: 24),
              _buildTaskTitleField(),
              SizedBox(height: 24),
              _buildTeacherSelection(),
              SizedBox(height: 24),
              _buildDueDateField(),
              SizedBox(height: 24),
              _buildPrioritySelection(),
              SizedBox(height: 24),
              _buildTaskDescription(),
              SizedBox(height: 40),
            ]),
          ),
        ),
        _buildActionButtons(),
        CommonWidgets.buildClassTeacherBottomNavigation(currentIndex: _currentIndex, onTap: (index) => setState(() => _currentIndex = index)),
      ]),
    );
  }

  Widget _buildSchoolHeader() {
    return Container(
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white),
      child: Row(children: [
        Container(width: 36, height: 36, decoration: BoxDecoration(color: Color(0xFF2563EB), shape: BoxShape.circle), child: Center(child: Text('A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)))),
        SizedBox(width: 12),
        Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Aditya International School', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
          Text('Powered by Toki Tech', style: TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
        ]),
        Spacer(),
        Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(20)), child: Text('తెలుగు', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFFFF9800)))),
      ]),
    );
  }

  Widget _buildPageTitleBar() {
    return Container(
      height: 56,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1))),
      child: Row(children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Color(0xFFF3F4F6), shape: BoxShape.circle), child: Icon(Icons.arrow_back, size: 18, color: Color(0xFF374151))),
        ),
        SizedBox(width: 16),
        Text('Create New Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
      ]),
    );
  }

  Widget _buildTaskTitleField() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Task Title', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF7A808E))),
      SizedBox(height: 8),
      Container(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Color(0xFFE3E6EF), width: 1)),
        child: TextField(controller: _titleController, decoration: InputDecoration(border: InputBorder.none, hintText: 'e.g., Upload Term 1 Grades', hintStyle: TextStyle(fontSize: 13, color: Color(0xFFA0A4B5))), style: TextStyle(fontSize: 13, color: Color(0xFF111827))),
      ),
    ]);
  }

  Widget _buildTeacherSelection() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Assign to Teacher', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF7A808E))),
      SizedBox(height: 8),
      Column(
        children: List.generate(_teachers.length, (index) {
          final teacher = _teachers[index];
          final isSelected = index == _selectedTeacherIndex;
          return Container(
            margin: EdgeInsets.only(bottom: 8),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => setState(() => _selectedTeacherIndex = index),
                child: Container(
                  width: double.infinity,
                  height: 60,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? Color(0xFF2D7EFF) : Color(0xFFE3E6EF), width: isSelected ? 2 : 1),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(teacher['name'], style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
                    SizedBox(height: 2),
                    Text(teacher['subject'], style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                  ]),
                ),
              ),
            ),
          );
        }),
      ),
    ]);
  }

  Widget _buildDueDateField() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Due Date', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF7A808E))),
      SizedBox(height: 8),
      GestureDetector(
        onTap: () async {
          final picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2030));
          if (picked != null) {
            // You may want to store selected date; for demo just set controller text
            setState(() {
              // naive formatting
              final formatted = "${picked.month}/${picked.day}/${picked.year}";
              _descriptionController.text = _descriptionController.text; // keep description as-is
              // create a small visual hint by filling title if empty — optional
            });
          }
        },
        child: Container(
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Color(0xFFE3E6EF), width: 1)),
          child: Row(children: [Text('Select due date', style: TextStyle(fontSize: 13, color: Color(0xFFA0A4B5))), Spacer(), Icon(Icons.calendar_today, size: 18, color: Color(0xFF6B7280))]),
        ),
      ),
    ]);
  }

  Widget _buildPrioritySelection() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Priority Level', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF7A808E))),
      SizedBox(height: 8),
      Row(
        children: List.generate(_priorities.length, (index) {
          final isSelected = index == _selectedPriority;
          final priority = _priorities[index];
          Color getDotColor(String p) {
            switch (p) {
              case 'High':
                return Color(0xFFEF4444);
              case 'Medium':
                return Color(0xFFF59E0B);
              case 'Low':
                return Color(0xFF22C55E);
              default:
                return Color(0xFF6B7280);
            }
          }

          return Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 4),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => _selectedPriority = index),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(color: isSelected ? Color(0xFFEAF3FF) : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: isSelected ? Color(0xFF2D7EFF) : Color(0xFFDADDEA))),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: getDotColor(priority), shape: BoxShape.circle)),
                      SizedBox(width: 6),
                      Text(priority, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: isSelected ? Color(0xFF2D7EFF) : Color(0xFF707A8C))),
                    ]),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    ]);
  }

  Widget _buildTaskDescription() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Task Description', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF7A808E))),
      SizedBox(height: 8),
      Container(
        height: 140,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Color(0xFFE3E6EF), width: 1)),
        child: TextField(controller: _descriptionController, maxLines: null, expands: true, decoration: InputDecoration(border: InputBorder.none, hintText: 'Provide detailed instructions for the task...', hintStyle: TextStyle(fontSize: 13, color: Color(0xFFA0A4B5))), style: TextStyle(fontSize: 13, color: Color(0xFF111827))),
      ),
    ]);
  }

  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Color(0xFF2D7EFF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: BorderSide(color: Color(0xFF2D7EFF)))),
            child: Text('Cancel', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: _assignTask,
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF2D7EFF), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
            child: Text('Assign Task', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          ),
        ),
      ]),
    );
  }
}