// lib/screens/class_teacher/ticket_details.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class TicketDetailsPage extends StatefulWidget {
  final Map<String, dynamic> ticket;

  const TicketDetailsPage({Key? key, required this.ticket}) : super(key: key);

  @override
  _TicketDetailsPageState createState() => _TicketDetailsPageState();
}

class _TicketDetailsPageState extends State<TicketDetailsPage> {
  int _currentIndex = 2;
  final TextEditingController _replyController = TextEditingController();

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Open':
        return Color(0xFFEF4444);
      case 'In Progress':
        return Color(0xFFF59E0B);
      case 'Resolved':
        return Color(0xFF22C55E);
      default:
        return Color(0xFF6B7280);
    }
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status) {
      case 'Open':
        return Color(0xFFFEE2E2);
      case 'In Progress':
        return Color(0xFFFEF3C7);
      case 'Resolved':
        return Color(0xFFDCFCE7);
      default:
        return Color(0xFFF3F4F6);
    }
  }

  void _sendReply() {
    if (_replyController.text.trim().isNotEmpty) {
      print('Sending reply: ${_replyController.text}');
      _replyController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reply sent successfully')),
      );
    }
  }

  void _markAsResolved() {
    setState(() {
      widget.ticket['status'] = 'Resolved';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Ticket marked as resolved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F7FA),
      body: Column(
        children: [
          _buildSchoolHeader(),
          _buildSectionHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildTicketCard(),
                  SizedBox(height: 20),
                  _buildAddReplySection(),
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
      height: 72,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: Color(0xFF2563EB), shape: BoxShape.circle),
            child: Center(
              child: Text('A', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
            ),
          ),
          SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Aditya International School', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
              Text('Powered by Toki Tech', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
            ],
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Color(0xFFFFF3E5), borderRadius: BorderRadius.circular(20)),
            child: Text('తెలుగు', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFFFB923C))),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Container(
      height: 56,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1))),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: Color(0xFFF3F4F6), shape: BoxShape.circle),
              child: Icon(Icons.arrow_back, size: 18, color: Color(0xFF374151)),
            ),
          ),
          SizedBox(width: 16),
          Text('Ticket Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF111827))),
        ],
      ),
    );
  }

  Widget _buildTicketCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: Offset(0, 2)),
      ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(widget.ticket['title'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF111827)))),
          SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: _getStatusBackgroundColor(widget.ticket['status']), borderRadius: BorderRadius.circular(12)),
            child: Text(widget.ticket['status'], style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: _getStatusColor(widget.ticket['status']))),
          ),
        ]),
        SizedBox(height: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Student: ${widget.ticket['parentName'].replaceAll('Mr. ', '').replaceAll('Mrs. ', '')}', style: TextStyle(fontSize: 12, color: Color(0xFF4B5563))),
          SizedBox(height: 4),
          Text('Parent: ${widget.ticket['parentName']}', style: TextStyle(fontSize: 12, color: Color(0xFF4B5563))),
          SizedBox(height: 4),
          Text(widget.ticket['date'], style: TextStyle(fontSize: 12, color: Color(0xFF4B5563))),
        ]),
        SizedBox(height: 12),
        Divider(color: Color(0xFFE5E7EB), height: 1),
        SizedBox(height: 12),
        Text(widget.ticket['description'], style: TextStyle(fontSize: 13, color: Color(0xFF374151), height: 1.5)),
      ]),
    );
  }

  Widget _buildAddReplySection() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Add Reply', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF111827))),
      SizedBox(height: 8),
      Container(
        height: 160,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Color(0xFFE5E7EB), width: 1)),
        child: TextField(
          controller: _replyController,
          maxLines: null,
          expands: true,
          decoration: InputDecoration(border: InputBorder.none, hintText: 'Type your message here...', hintStyle: TextStyle(fontSize: 13, color: Color(0xFF9CA3AF))),
          style: TextStyle(fontSize: 13, color: Color(0xFF374151)),
        ),
      ),
      SizedBox(height: 12),
      Row(children: [
        Expanded(child: _buildAttachmentButton(icon: Icons.attach_file, text: 'Attach File')),
        SizedBox(width: 12),
        Expanded(child: _buildAttachmentButton(icon: Icons.mic_none, text: 'Voice Note')),
      ]),
      SizedBox(height: 16),
      Row(children: [
        Expanded(child: _buildActionButton(text: 'Send Reply', isPrimary: true, onPressed: _sendReply)),
        SizedBox(width: 12),
        Expanded(child: _buildActionButton(text: 'Mark as Resolved', isPrimary: false, onPressed: _markAsResolved)),
      ]),
    ]);
  }

  Widget _buildAttachmentButton({required IconData icon, required String text}) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Color(0xFFE5E7EB), width: 1), borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 16, color: Color(0xFF2563EB)),
        SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF2563EB))),
      ]),
    );
  }

  Widget _buildActionButton({required String text, required bool isPrimary, required VoidCallback onPressed}) {
    return Container(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? Color(0xFF2563EB) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : Color(0xFF2563EB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: isPrimary ? BorderSide.none : BorderSide(color: Color(0xFF2563EB), width: 1.5),
          ),
        ),
        child: Text(text, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
