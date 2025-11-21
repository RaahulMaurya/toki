// lib/screens/parents/more_options_page.dart
import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class MoreOptionsPage extends StatefulWidget {
  const MoreOptionsPage({Key? key}) : super(key: key);

  @override
  _MoreOptionsPageState createState() => _MoreOptionsPageState();
}

class _MoreOptionsPageState extends State<MoreOptionsPage> {
  String _selectedLanguage = 'తెలుగు';
  int _currentIndex = 3; // More tab active

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage = _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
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
      // already here
        break;
    }
  }

  void _logout() {
    // implement real logout flow as needed
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            // App header (school + language)
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Orange hero
                    _buildHeroSection(),

                    // Body content
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionTitle('Profile & Settings'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'My Profile',
                            subtitle: 'View and edit your details',
                            icon: Icons.person,
                            color: CommonWidgets.infoColor,
                            onTap: () => Navigator.pushNamed(context, ParentsRoutes.profile),
                          ),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Settings',
                            subtitle: 'App preferences',
                            icon: Icons.settings,
                            color: Colors.purple,
                            onTap: () => Navigator.pushNamed(context, ParentsRoutes.settings),
                          ),

                          const SizedBox(height: 24),
                          _buildSectionTitle('Academic'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Academic Calendar',
                            subtitle: 'View full year schedule',
                            icon: Icons.calendar_today,
                            color: CommonWidgets.warningColor,
                            onTap: () => Navigator.pushNamed(context, ParentsRoutes.academicCalendar),
                          ),

                          const SizedBox(height: 24),
                          _buildSectionTitle('Support'),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Help & Support',
                            subtitle: 'Get help using the app',
                            icon: Icons.help_outline,
                            color: CommonWidgets.errorColor,
                            onTap: () => Navigator.pushNamed(context, ParentsRoutes.support),
                          ),
                          const SizedBox(height: 12),
                          _buildSettingsCard(
                            title: 'Contact School',
                            subtitle: 'Phone & email details',
                            icon: Icons.phone,
                            color: CommonWidgets.infoColor,
                            onTap: () => Navigator.pushNamed(context, ParentsRoutes.contactSchool),
                          ),
                          const SizedBox(height: 12),
                          _buildLogoutCard(),
                          const SizedBox(height: 28),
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
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: BoxDecoration(
        gradient: CommonWidgets.parentsHeroGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Text(
            'More Options',
            style: CommonWidgets.titleLarge(color: Colors.white),
          ),
          const SizedBox(height: 12),

          // The main account card inside hero (rounded inset card)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFB84315).withOpacity(0.12), // subtle tinted card background
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFBD3E22), // deep orange card
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.transparent),
              ),
              child: Row(
                children: [
                  // Avatar circle
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xFF8A2D18),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'A',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Rajesh & Priya Sharma', style: CommonWidgets.titleMedium(color: Colors.white)),
                        const SizedBox(height: 4),
                        Text('Parents of Ananya Sharma', style: CommonWidgets.bodySmall(color: Colors.white.withOpacity(0.9))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CommonWidgets.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle, style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: CommonWidgets.textSecondary, size: 20),
        ],
      ),
    );
  }

  Widget _buildLogoutCard() {
    return GestureDetector(
      onTap: _logout,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: CommonWidgets.borderColor),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: CommonWidgets.errorColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.power_settings_new, color: CommonWidgets.errorColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Logout', style: CommonWidgets.bodyMedium(color: CommonWidgets.errorColor).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('Sign out of your account', style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: CommonWidgets.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}