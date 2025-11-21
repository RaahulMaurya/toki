// lib/screens/parents/grades_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class GradesPage extends StatefulWidget {
  const GradesPage({Key? key}) : super(key: key);

  @override
  _GradesPageState createState() => _GradesPageState();
}

class _GradesPageState extends State<GradesPage> {
  String _selectedLanguage = 'తెలుగు';

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, ParentsRoutes.home);
    } else if (index == 1) {
      Navigator.pushNamed(context, ParentsRoutes.busTracking);
    } else if (index == 2) {
      Navigator.pushNamed(context, ParentsRoutes.tickets);
    } else if (index == 3) {
      Navigator.pushNamed(context, ParentsRoutes.moreOptions);
    }
  }

  @override
  Widget build(BuildContext context) {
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

            // content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  children: [
                    _buildHeroSection(),
                    const SizedBox(height: 14),

                    // section title
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Text('All Exam Results', style: CommonWidgets.titleLarge()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // exam cards
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          _buildExamCard(
                            examTitle: 'Mid-term Examination',
                            month: 'October 2025',
                            gradeLabel: 'A+',
                            percentage: '92%',
                            rank: '3',
                            subjects: [
                              {'subject': 'Mathematics', 'score': '95/100', 'grade': 'A+'},
                              {'subject': 'Science', 'score': '92/100', 'grade': 'A+'},
                              {'subject': 'English', 'score': '88/100', 'grade': 'A'},
                              {'subject': 'Hindi', 'score': '90/100', 'grade': 'A+'},
                              {'subject': 'Social Studies', 'score': '94/100', 'grade': 'A+'},
                            ],
                            showAvatar: true,
                          ),
                          const SizedBox(height: 16),
                          _buildExamCard(
                            examTitle: 'First Unit Test',
                            month: 'September 2025',
                            gradeLabel: 'A',
                            percentage: '88%',
                            rank: '5',
                            subjects: [
                              {'subject': 'Mathematics', 'score': '90/100', 'grade': 'A+'},
                              {'subject': 'Science', 'score': '85/100', 'grade': 'A'},
                              {'subject': 'English', 'score': '86/100', 'grade': 'A'},
                              {'subject': 'Hindi', 'score': '88/100', 'grade': 'A'},
                              {'subject': 'Social Studies', 'score': '91/100', 'grade': 'A+'},
                            ],
                            showAvatar: false,
                          ),
                          const SizedBox(height: 16),
                          _buildExamCard(
                            examTitle: 'Second Unit Test',
                            month: 'August 2025',
                            gradeLabel: 'A-',
                            percentage: '85%',
                            rank: '7',
                            subjects: [
                              {'subject': 'Mathematics', 'score': '80/100', 'grade': 'A-'},
                              {'subject': 'Science', 'score': '85/100', 'grade': 'A'},
                              {'subject': 'English', 'score': '78/100', 'grade': 'B+'},
                              {'subject': 'Hindi', 'score': '88/100', 'grade': 'A'},
                              {'subject': 'Social Studies', 'score': '92/100', 'grade': 'A+'},
                            ],
                            showAvatar: false,
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.bottomNavigationBar(
        currentIndex: 0,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF97316), Color(0xFFF59E0B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      child: Column(
        children: [
          // top row: back + avatar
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
                  child: Icon(Icons.arrow_back, color: CommonWidgets.primaryColor),
                ),
              ),
              const Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, color: CommonWidgets.primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // title
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Grades & Report Cards', style: CommonWidgets.headlineMedium(color: Colors.white)),
          ),
          const SizedBox(height: 14),

          // translucent latest result card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                // left block: grade + percent
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Latest Result - Mid-term Exam', style: CommonWidgets.bodyMedium(color: Colors.white.withOpacity(0.95))),
                      const SizedBox(height: 8),
                      Text('A+', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 6),
                      Text('92%', style: CommonWidgets.bodyMedium(color: Colors.white.withOpacity(0.95))),
                      const SizedBox(height: 4),
                      Text('Rank: 3rd in class', style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.95))),
                    ],
                  ),
                ),

                // right decorative avatars
                const SizedBox(width: 12),
                Stack(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.person, color: CommonWidgets.primaryColor, size: 20),
                    ),
                    Positioned(
                      left: 28,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: CommonWidgets.primaryColor, width: 2),
                        ),
                        child: Icon(Icons.person, color: CommonWidgets.primaryColor, size: 20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildExamCard({
    required String examTitle,
    required String month,
    required String gradeLabel,
    required String percentage,
    required String rank,
    required List<Map<String, String>> subjects,
    required bool showAvatar,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(examTitle, style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
              const SizedBox(height: 4),
              Text(month, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
              const SizedBox(height: 12),

              Row(
                children: [
                  _gradeBadge('$gradeLabel Grade', CommonWidgets.successColor),
                  const SizedBox(width: 8),
                  _gradeBadge(percentage, CommonWidgets.infoColor),
                  const SizedBox(width: 8),
                  _gradeBadge('Rank $rank', CommonWidgets.warningColor),
                ],
              ),

              const SizedBox(height: 14),
              Container(height: 1, color: CommonWidgets.borderColor),
              const SizedBox(height: 14),

              // subjects
              Column(
                children: subjects.map((subject) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(subject['subject']!, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500)),
                        ),
                        Text(subject['score']!, style: CommonWidgets.bodyMedium(color: CommonWidgets.textSecondary)),
                        const SizedBox(width: 12),
                        _subjectBadge(subject['grade']!),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          // small floating avatar on top-right if showAvatar true
          if (showAvatar)
            Positioned(
              top: -8,
              right: -8,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: CommonWidgets.borderColor),
                ),
                child: Icon(Icons.person, size: 18, color: CommonWidgets.textSecondary),
              ),
            ),
        ],
      ),
    );
  }

  Widget _gradeBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: CommonWidgets.bodySmall(color: color).copyWith(fontWeight: FontWeight.w700)),
    );
  }

  Widget _subjectBadge(String grade) {
    Color color;
    switch (grade) {
      case 'A+':
        color = CommonWidgets.successColor;
        break;
      case 'A':
        color = CommonWidgets.infoColor;
        break;
      case 'A-':
        color = Colors.purple;
        break;
      case 'B+':
        color = CommonWidgets.warningColor;
        break;
      default:
        color = CommonWidgets.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(grade, style: CommonWidgets.bodySmall(color: color).copyWith(fontWeight: FontWeight.w600)),
    );
  }
}