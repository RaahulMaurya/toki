// lib/screens/class_teacher/search_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<Map<String, dynamic>> _categories = [
    {
      'title': 'Student Search',
      'subtitle': 'Find students by name or ID',
      'icon': Icons.person_search,
      'color': CommonWidgets.primaryColor,
    },
    {
      'title': 'Attendance Records',
      'subtitle': 'View and manage attendance',
      'icon': Icons.calendar_today,
      'color': CommonWidgets.successColor,
    },
    {
      'title': 'Grade Search',
      'subtitle': 'Search student grades',
      'icon': Icons.grade,
      'color': CommonWidgets.warningColor,
    },
    {
      'title': 'Parent Contacts',
      'subtitle': 'Find parent information',
      'icon': Icons.contacts,
      'color': CommonWidgets.infoColor,
    },
  ];

  void _navigateToCategory(String categoryTitle) {
    // TODO: Implement navigation based on category
    print('Navigating to: $categoryTitle');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonWidgets.scaffoldBackground,
      appBar: AppBar(
        title: Text('Search'),
        backgroundColor: CommonWidgets.cardBackground,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Search Categories',
              style: CommonWidgets.titleLarge(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: _categories.map((category) => _buildCategoryCard(category)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> category) {
    return CommonWidgets.card(
      onTap: () => _navigateToCategory(category['title']),
      child: Row(
        children: [
          // Icon Tile
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: category['color'].withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(category['icon'], size: 22, color: category['color']),
          ),

          // Text Block
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category['title'],
                  style: CommonWidgets.bodyMedium(color: CommonWidgets.textPrimary).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category['subtitle'],
                  style: CommonWidgets.bodySmall(color: CommonWidgets.textSecondary),
                ),
              ],
            ),
          ),

          // Chevron
          Icon(Icons.chevron_right, size: 20, color: CommonWidgets.textSecondary),
        ],
      ),
    );
  }
}