// lib/screens/class_teacher/settings_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _currentIndex = 3;
  bool _darkModeEnabled = false;

  void _navigateToProfile() {
    debugPrint('Navigate to profile');
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: CommonWidgets.textSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              debugPrint('User logged out');
              // Hook actual logout logic here
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = 16.0;

    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: 'తెలుగు',
              onLanguageToggle: () {
                // toggle language
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8),
                child: Column(
                  children: [
                    // Profile card (top)
                    CommonWidgets.card(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: CommonWidgets.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'RS',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Mrs. Raghini Sharma',
                                        style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary)
                                            .copyWith(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Class Teacher: Class 8B',
                                        style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // button row (view profile)
                          Container(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: CommonWidgets.actionButton(
                              text: 'View Profile',
                              onPressed: _navigateToProfile,
                              isPrimary: false,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Preferences section title
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Preferences', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
                    ),
                    const SizedBox(height: 10),

                    // Dark mode row
                    _buildPreferenceRow(
                      icon: Icons.nightlight_round,
                      title: 'Dark Mode',
                      hasSwitch: true,
                      value: _darkModeEnabled,
                      onChanged: (val) {
                        setState(() => _darkModeEnabled = val);
                      },
                    ),
                    const SizedBox(height: 10),

                    _buildPreferenceRow(
                      icon: Icons.download,
                      title: 'Download Reports',
                      hasSwitch: false,
                      onTap: () => debugPrint('Navigate to download reports'),
                    ),
                    const SizedBox(height: 10),

                    _buildPreferenceRow(
                      icon: Icons.language,
                      title: 'Language Preferences',
                      hasSwitch: false,
                      onTap: () => debugPrint('Navigate to language preferences'),
                    ),

                    // Support section
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Support', style: CommonWidgets.titleMedium(color: CommonWidgets.textPrimary)),
                    ),
                    const SizedBox(height: 10),

                    _buildSupportRow(
                      icon: Icons.lock,
                      title: 'Privacy & Security',
                      onTap: () => debugPrint('Navigate to privacy & security'),
                    ),
                    const SizedBox(height: 10),
                    _buildSupportRow(
                      icon: Icons.headset_mic,
                      title: 'Contact Support',
                      onTap: () => debugPrint('Navigate to contact support'),
                    ),
                    const SizedBox(height: 10),
                    _buildSupportRow(
                      icon: Icons.info,
                      title: 'About Toki Tech',
                      onTap: () => debugPrint('Navigate to about Toki Tech'),
                    ),

                    // Logout card
                    const SizedBox(height: 20),
                    CommonWidgets.card(
                      onTap: _showLogoutConfirmation,
                      child: Row(
                        children: [
                          const Icon(Icons.logout, size: 20, color: Colors.red),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Logout',
                              style: CommonWidgets.bodyMedium(color: Colors.red).copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Footer
                    const SizedBox(height: 24),
                    Text('Version 2.0.1', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 6),
                    Text('© 2025 Toki Tech', style: CommonWidgets.caption(color: CommonWidgets.textSecondary)),
                    const SizedBox(height: 28),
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
            // keep bottom navigation behavior consistent
          });
        },
      ),
    );
  }

  Widget _buildPreferenceRow({
    required IconData icon,
    required String title,
    bool hasSwitch = false,
    bool value = false,
    ValueChanged<bool>? onChanged,
    VoidCallback? onTap,
  }) {
    return CommonWidgets.card(
      onTap: onTap,
      child: Row(
        children: [
          CommonWidgets.iconCircle(icon: icon, backgroundColor: CommonWidgets.primaryColor, size: 40, iconSize: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500),
            ),
          ),
          if (hasSwitch)
            Switch(value: value, onChanged: onChanged, activeColor: CommonWidgets.primaryColor)
          else
            Icon(Icons.chevron_right, size: 20, color: CommonWidgets.textSecondary),
        ],
      ),
    );
  }

  Widget _buildSupportRow({required IconData icon, required String title, required VoidCallback onTap}) {
    return CommonWidgets.card(
      onTap: onTap,
      child: Row(
        children: [
          CommonWidgets.iconCircle(icon: icon, backgroundColor: CommonWidgets.primaryColor, size: 40, iconSize: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: CommonWidgets.textSecondary),
        ],
      ),
    );
  }
}
