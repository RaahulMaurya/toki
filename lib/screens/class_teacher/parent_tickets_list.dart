// lib/screens/class_teacher/parent_tickets_list.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class ParentTicketsListPage extends StatefulWidget {
  const ParentTicketsListPage({Key? key}) : super(key: key);

  @override
  _ParentTicketsListPageState createState() => _ParentTicketsListPageState();
}

class _ParentTicketsListPageState extends State<ParentTicketsListPage> {
  int _currentIndex = 2;
  int _selectedFilter = 0;

  final List<String> _filters = ['All (13)', 'Open (2)', 'In Progress (2)', 'Resolved (9)'];

  // Sample ticket data
  final List<Map<String, dynamic>> _tickets = [
    {
      'id': '1',
      'title': 'Request for Leave – Medical',
      'status': 'Open',
      'description': 'My son is suffering from fever and doctor has advised 3 days rest. Please grant leave from Nov 10-12, 2025.',
      'parentName': 'Rajesh Singh',
      'date': 'Nov 8, 2025',
      'replies': 1,
    },
    {
      'id': '2',
      'title': 'Bus Route Change Request',
      'status': 'In Progress',
      'description': 'We have moved to a new address in the same area. Requesting to include our new society in the bus route.',
      'parentName': 'Priya Sharma',
      'date': 'Nov 7, 2025',
      'replies': 2,
    },
    {
      'id': '3',
      'title': 'Fee Payment Issue',
      'status': 'Open',
      'description': 'I am unable to pay the fees through the online portal. Getting error message during transaction.',
      'parentName': 'Anil Kumar',
      'date': 'Nov 6, 2025',
      'replies': 0,
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Open': return CommonWidgets.errorColor;
      case 'In Progress': return CommonWidgets.warningColor;
      case 'Resolved': return CommonWidgets.successColor;
      default: return CommonWidgets.textSecondary;
    }
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status) {
      case 'Open': return Color(0xFFFEE2E2);
      case 'In Progress': return Color(0xFFFEF3C7);
      case 'Resolved': return Color(0xFFDCFCE7);
      default: return Color(0xFFF3F4F6);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = _tickets.where((t) => t['status'] == 'Open').length;
    final inProgressCount = _tickets.where((t) => t['status'] == 'In Progress').length;
    final resolvedCount = _tickets.where((t) => t['status'] == 'Resolved').length;

    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // School Header
            CommonWidgets.appHeader(
              onLanguageToggle: () {
                // Handle language toggle
              },
            ),

            // Gradient Header
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: CommonWidgets.ticketsGradient,
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.arrow_back, size: 18, color: Colors.white),
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        'Parent Tickets',
                        style: CommonWidgets.titleLarge(color: Colors.white).copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSummaryTile('$pendingCount', 'Open'),
                      _buildSummaryTile('$inProgressCount', 'In Progress'),
                      _buildSummaryTile('$resolvedCount', 'Resolved'),
                    ],
                  ),
                ],
              ),
            ),

            // Filter Tabs
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              color: Colors.white,
              child: Row(
                children: List.generate(_filters.length, (index) {
                  final isSelected = index == _selectedFilter;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFilter = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        padding: EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white : Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ] : null,
                        ),
                        child: Text(
                          _filters[index],
                          textAlign: TextAlign.center,
                          style: CommonWidgets.bodySmall(
                            color: isSelected ? CommonWidgets.primaryColor : CommonWidgets.textSecondary,
                          ).copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Tickets List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: _tickets.length,
                itemBuilder: (context, index) {
                  final ticket = _tickets[index];
                  return _buildTicketCard(ticket);
                },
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

  Widget _buildSummaryTile(String count, String label) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 4),
            Text(
              label,
              style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.8)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticket) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 12),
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
              Expanded(
                child: Text(
                  ticket['title'],
                  style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 8),
              CommonWidgets.badge(
                text: ticket['status'],
                backgroundColor: _getStatusBackgroundColor(ticket['status']),
                textColor: _getStatusColor(ticket['status']),
              ),
            ],
          ),

          // Description
          SizedBox(height: 8),
          Text(
            ticket['description'],
            style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          // Metadata
          SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ticket['parentName'],
                style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                ticket['date'],
                style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
              ),
            ],
          ),

          // Footer with replies
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.chat_bubble_outline, size: 16, color: CommonWidgets.textSecondary),
              SizedBox(width: 4),
              Text(
                '${ticket['replies']} ${ticket['replies'] == 1 ? 'reply' : 'replies'}',
                style: CommonWidgets.caption(color: CommonWidgets.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}