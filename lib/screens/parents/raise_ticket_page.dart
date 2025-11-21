// lib/screens/parents/raise_ticket_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class RaiseTicketPage extends StatefulWidget {
  const RaiseTicketPage({Key? key}) : super(key: key);

  @override
  _RaiseTicketPageState createState() => _RaiseTicketPageState();
}

class _RaiseTicketPageState extends State<RaiseTicketPage> {
  String _selectedLanguage = 'తెలుగు';
  String? _selectedCategory;
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  int _currentIndex = 2;

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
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
        Navigator.pushReplacementNamed(context, ParentsRoutes.tickets);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, ParentsRoutes.moreOptions);
        break;
    }
  }

  void _submitTicket() {
    // TODO: wire submit to backend
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ticket submitted')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.arrow_back, color: CommonWidgets.textPrimary),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text('Raise New Ticket', style: CommonWidgets.headlineMedium(color: CommonWidgets.textPrimary)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Category dropdown
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCategory,
                          hint: Text('Category', style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
                          items: [
                            'Leave Request',
                            'Transport',
                            'Academic',
                            'Fee Related',
                            'Other',
                          ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                          onChanged: (v) => setState(() => _selectedCategory = v),
                          icon: Icon(Icons.arrow_drop_down, color: CommonWidgets.textSecondary),
                          isExpanded: true,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Subject
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: TextField(
                        controller: _subjectController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Brief title of your concern',
                          hintStyle: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Description
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: Container(
                        height: 160,
                        child: TextField(
                          controller: _descriptionController,
                          maxLines: null,
                          expands: true,
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Describe your concern in detail...',
                            hintStyle: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Voice note
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: CommonWidgets.borderColor),
                      ),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // implement recording
                            },
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(color: CommonWidgets.infoColor.withOpacity(0.12), shape: BoxShape.circle),
                              child: Icon(Icons.mic, size: 30, color: CommonWidgets.infoColor),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text('Tap to Record', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          Text('You can add a voice message', style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Submit button (full width)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _submitTicket,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CommonWidgets.infoColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 6,
                        ),
                        child: Text('Submit Ticket', style: CommonWidgets.bodyMedium(color: Colors.white).copyWith(fontWeight: FontWeight.bold)),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.bottomNavigationBar(currentIndex: _currentIndex, onTap: _onBottomNavTap),
    );
  }
}