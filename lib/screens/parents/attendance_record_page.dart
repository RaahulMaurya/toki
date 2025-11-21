import 'package:flutter/material.dart';
import '../../routes/parents_routes.dart';
import '../../widgets/common_widgets.dart';

class AttendanceRecordPage extends StatefulWidget {
  const AttendanceRecordPage({Key? key}) : super(key: key);

  @override
  _AttendanceRecordPageState createState() => _AttendanceRecordPageState();
}

class _AttendanceRecordPageState extends State<AttendanceRecordPage> {
  String _selectedLanguage = 'తెలుగు';
  bool _showRecentDays = true;

  void _toggleLanguage() {
    setState(() {
      _selectedLanguage =
      _selectedLanguage == 'తెలుగు' ? 'English' : 'తెలుగు';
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
            // Header same as other parents pages
            CommonWidgets.appHeader(
              schoolName: 'Aditya International School',
              poweredBy: 'Powered by Toki Tech',
              selectedLanguage: _selectedLanguage,
              onLanguageToggle: _toggleLanguage,
              schoolInitial: 'A',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAttendanceHeaderCard(),
                    const SizedBox(height: 20),
                    _buildTabs(),
                    const SizedBox(height: 16),
                    _showRecentDays
                        ? _buildRecentDaysList()
                        : _buildMonthlyView(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonWidgets.bottomNavigationBar(
        currentIndex: 0, // Home highlighted, like in the screenshot
        onTap: _onBottomNavTap,
      ),
    );
  }

  // GREEN HEADER + INNER SUMMARY CARD
  Widget _buildAttendanceHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button + title
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Attendance Record',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Inner dark green summary card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF047857),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'This Month (November)',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '95.5%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _SummaryStat(value: '21', label: 'Present'),
                    _SummaryStat(value: '1', label: 'Absent'),
                    _SummaryStat(value: '22', label: 'Total Days'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TOGGLE TABS: RECENT DAYS / MONTHLY VIEW
  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _showRecentDays = true);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: _showRecentDays
                      ? const Color(0xFF22C55E)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Recent Days',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                      _showRecentDays ? Colors.white : CommonWidgets.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _showRecentDays = false);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: !_showRecentDays
                      ? const Color(0xFF22C55E)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Monthly View',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                      !_showRecentDays ? Colors.white : CommonWidgets.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // RECENT DAYS LIST (FIRST SCREENSHOT)
  Widget _buildRecentDaysList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Last 6 Days',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: CommonWidgets.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            _dayRow('Saturday', 'Nov 9', true),
            _dayRow('Friday', 'Nov 8', true),
            _dayRow('Thursday', 'Nov 7', true),
            _dayRow('Wednesday', 'Nov 6', false),
            _dayRow('Tuesday', 'Nov 5', true),
            _dayRow('Monday', 'Nov 4', true),
          ],
        ),
      ],
    );
  }

  Widget _dayRow(String day, String date, bool present) {
    final Color iconBg = present
        ? const Color(0xFFEFFDF4)
        : const Color(0xFFFFF1F2);
    final Color iconColor =
    present ? const Color(0xFF16A34A) : const Color(0xFFEF4444);
    final Color pillBg = iconBg;
    final Color pillText = iconColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CommonWidgets.card(
        hasShadow: false,
        borderColor: const Color(0xFFE5E7EB), // FIXED: Changed borderClr to borderColor
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                present ? Icons.check : Icons.close,
                size: 22,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day,
                    style: const TextStyle(
                      fontSize: 14,
                      color: CommonWidgets.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date,
                    style: CommonWidgets.bodySmall(),
                  ),
                ],
              ),
            ),
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                present ? 'Present' : 'Absent',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: pillText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // MONTHLY VIEW (SECOND SCREENSHOT)
  Widget _buildMonthlyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Monthly Summary',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: CommonWidgets.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            _monthRow(
              month: 'November 2025',
              percentLabel: '95.5%',
              percentColor: CommonWidgets.successColor,
              present: 21,
              absent: 1,
              total: 22,
            ),
            _monthRow(
              month: 'October 2025',
              percentLabel: '92.3%',
              percentColor: CommonWidgets.infoColor,
              present: 24,
              absent: 2,
              total: 26,
            ),
            _monthRow(
              month: 'September 2025',
              percentLabel: '100%',
              percentColor: CommonWidgets.successColor,
              present: 22,
              absent: 0,
              total: 22,
            ),
            _monthRow(
              month: 'August 2025',
              percentLabel: '95.8%',
              percentColor: CommonWidgets.successColor,
              present: 23,
              absent: 1,
              total: 24,
            ),
          ],
        ),
      ],
    );
  }

  Widget _monthRow({
    required String month,
    required String percentLabel,
    required Color percentColor,
    required int present,
    required int absent,
    required int total,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CommonWidgets.card(
        hasShadow: false,
        borderColor: const Color(0xFFE5E7EB), // FIXED: Changed borderClr to borderColor
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // top row: month + % badge
            Row(
              children: [
                Text(
                  month,
                  style: const TextStyle(
                    fontSize: 14,
                    color: CommonWidgets.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: percentColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    percentLabel,
                    style: CommonWidgets.bodySmall(color: percentColor)
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // stats row: Present / Absent / Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _monthStat(
                  value: present.toString(),
                  label: 'Present',
                  color: CommonWidgets.successColor,
                ),
                _monthStat(
                  value: absent.toString(),
                  label: 'Absent',
                  color: CommonWidgets.errorColor,
                ),
                _monthStat(
                  value: total.toString(),
                  label: 'Total',
                  color: CommonWidgets.textPrimary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthStat({
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: CommonWidgets.bodySmall(),
        ),
      ],
    );
  }
}

// Small summary stat in green header inner card
class _SummaryStat extends StatelessWidget {
  final String value;
  final String label;

  const _SummaryStat({
    Key? key,
    required this.value,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}