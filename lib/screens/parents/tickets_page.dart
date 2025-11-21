// lib/screens/parents/tickets_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class TicketsPage extends StatefulWidget {
  const TicketsPage({Key? key}) : super(key: key);

  @override
  _TicketsPageState createState() => _TicketsPageState();
}

class _TicketsPageState extends State<TicketsPage> {
  String _selectedLanguage = 'తెలుగు';
  String _selectedFilter = 'All';
  int _currentIndex = 2;

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _setFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  void _onBottomNavTap(int index) {
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, ParentsRoutes.home);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, ParentsRoutes.busTracking);
        break;
      case 2:
      // already here
        break;
      case 3:
        Navigator.pushReplacementNamed(context, ParentsRoutes.moreOptions);
        break;
    }
  }

  void _navigateToRaiseTicket() {
    Navigator.pushNamed(context, ParentsRoutes.raiseTicket);
  }

  List<Map<String, dynamic>> _getFilteredTickets() {
    final allTickets = [
      {
        'category': 'Leave Request',
        'status': 'In Progress',
        'title': 'Request for Leave',
        'description': 'My daughter will be on leave from Nov 12-14 due to family function. Please appro...',
        'ticketId': '#T001',
        'date': 'Nov 8, 2025',
        'categoryColor': CommonWidgets.infoColor,
      },
      {
        'category': 'Transport',
        'status': 'Resolved',
        'title': 'Bus Timing Issue',
        'description': 'Bus is consistently late by 15-20 minutes for pickup. Can this be looked into?...',
        'ticketId': '#T002',
        'date': 'Nov 5, 2025',
        'categoryColor': CommonWidgets.infoColor,
      },
      {
        'category': 'Academic',
        'status': 'Resolved',
        'title': 'Homework Doubts',
        'description': 'Need clarification on Mathematics homework Exercise 5.2, Question 7...',
        'ticketId': '#T003',
        'date': 'Nov 3, 2025',
        'categoryColor': CommonWidgets.infoColor,
      },
    ];

    if (_selectedFilter == 'All') return allTickets;
    return allTickets.where((t) => t['status'] == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tickets = _getFilteredTickets();
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // header
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),

            // main content
            Expanded(
              child: NestedScrollView(
                headerSliverBuilder: (ctx, inner) {
                  return [
                    SliverToBoxAdapter(child: _buildGreenHeader()),
                    SliverToBoxAdapter(child: const SizedBox(height: 12)),
                    SliverToBoxAdapter(child: _buildFilterTabs()),
                  ];
                },
                body: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ListView.separated(
                    padding: const EdgeInsets.only(top: 16, bottom: 120),
                    itemCount: tickets.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final t = tickets[index];
                      return _buildTicketCard(
                        t['category'],
                        t['status'],
                        t['title'],
                        t['description'],
                        t['ticketId'],
                        t['date'],
                        t['categoryColor'],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // sticky raise button + bottom nav
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.transparent,
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _navigateToRaiseTicket,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CommonWidgets.infoColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 6,
                ),
                child: Text('+ Raise New Ticket', style: CommonWidgets.bodyMedium(color: Colors.white).copyWith(fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          CommonWidgets.bottomNavigationBar(currentIndex: _currentIndex, onTap: _onBottomNavTap),
        ],
      ),
    );
  }

  Widget _buildGreenHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF059669)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back, color: CommonWidgets.successColor),
              ),
            ),
            const Spacer(),
          ]),
          const SizedBox(height: 12),
          Text('My Tickets', style: CommonWidgets.headlineMedium(color: Colors.white)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildCounterBox('1', 'Active')),
              const SizedBox(width: 12),
              Expanded(child: _buildCounterBox('2', 'Resolved')),
              const SizedBox(width: 12),
              Expanded(child: _buildCounterBox('3', 'Total')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterBox(String count, String label) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.14), borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Text(count, style: CommonWidgets.headlineMedium(color: Colors.white).copyWith(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(label, style: CommonWidgets.bodySmall(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    final filters = ['All', 'Open', 'In Progress', 'Resolved'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: filters.map((f) {
          final isSelected = _selectedFilter == f;
          return Expanded(
            child: GestureDetector(
              onTap: () => _setFilter(f),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? CommonWidgets.infoColor : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isSelected ? CommonWidgets.infoColor : CommonWidgets.borderColor),
                ),
                child: Center(
                  child: Text(f, style: CommonWidgets.bodyMedium(color: isSelected ? Colors.white : CommonWidgets.textSecondary).copyWith(fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTicketCard(String category, String status, String title, String description, String ticketId, String date, Color categoryColor) {
    Color statusColor;
    Color statusBg;
    if (status == 'In Progress') {
      statusColor = CommonWidgets.warningColor;
      statusBg = statusColor.withOpacity(0.1);
    } else if (status == 'Resolved') {
      statusColor = CommonWidgets.successColor;
      statusBg = statusColor.withOpacity(0.1);
    } else {
      statusColor = CommonWidgets.textSecondary;
      statusBg = statusColor.withOpacity(0.08);
    }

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
          Row(children: [
            CommonWidgets.badge(text: status, backgroundColor: statusBg, textColor: statusColor),
            const Spacer(),
          ]),
          const SizedBox(height: 8),
          CommonWidgets.badge(text: category, backgroundColor: categoryColor.withOpacity(0.1), textColor: categoryColor),
          const SizedBox(height: 12),
          Text(title, style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
          const SizedBox(height: 8),
          Text(description, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          Text('$ticketId • $date', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
        ],
      ),
    );
  }
}