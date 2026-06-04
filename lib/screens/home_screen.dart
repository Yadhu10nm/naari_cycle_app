import 'package:flutter/material.dart';
import '../services/insight_engine.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/cycle_calculator.dart';
import '../localization/app_localizations.dart';
import 'main_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String _userName;
  late String _lastPeriodDate;
  late int _cycleLength;
  late int _cycleDay;
  late String _expectedDate;
  late String _status;
  late int _delay;
  int _score = 62;
  List<String> _observations = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _userName = StorageService.getUserName();
      _lastPeriodDate = StorageService.getLastPeriodDate();
      _cycleLength = StorageService.getCycleLength();
      _cycleDay = CycleCalculator.getCycleDay(_lastPeriodDate);
      DateTime exp = CycleCalculator.getExpectedDate(
        _lastPeriodDate,
        _cycleLength,
      );
      _expectedDate = CycleCalculator.formatDate(exp);
      _delay = CycleCalculator.getDelayDays(_lastPeriodDate, _cycleLength);

      // Check if on period today from logs
      bool onPeriod = StorageService.getDailyLogs().any(
        (log) =>
            log.date == CycleCalculator.formatDate(DateTime.now()) &&
            log.periodStarted,
      );

      _status = CycleCalculator.getCycleStatus(
        _lastPeriodDate,
        _cycleLength,
        onPeriod,
      );
      _deriveObservations();
    });
  }

  void _deriveObservations() {
    final logs = StorageService.getDailyLogs();
    final weeklyLogs = StorageService.getWeeklyLogs();
    _observations = [];
    _score = InsightEngine.cycleHealthScore(logs, weeklyLogs);
    _observations = InsightEngine.dailySnapshot(
      userName: _userName,
      dailyLogs: logs,
      weeklyLogs: weeklyLogs,
      cycleLength: _cycleLength,
      lastPeriodDate: _lastPeriodDate,
    ).skip(1).toList();
    if (logs.isNotEmpty) {
      _observations.addAll(
        InsightEngine.patternFindings(
          dailyLogs: logs,
          weeklyLogs: weeklyLogs,
          cycleLength: _cycleLength,
        ).take(1),
      );
    }
  }

  String _getGreeting(AppLocalizations l10n) {
    int hour = DateTime.now().hour;
    if (hour < 12) return l10n.translate('good_morning');
    if (hour < 17) return l10n.translate('good_afternoon');
    return l10n.translate('good_evening');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RefreshIndicator(
      onRefresh: () async {
        _loadData();
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildGreetingCard(l10n),
          const SizedBox(height: 16),
          _buildStatusBadge(l10n),
          const SizedBox(height: 16),
          if (_delay > 0 && _status != 'on_period') _buildDelayedWarning(l10n),
          const SizedBox(height: 16),
          _buildWhatWeNoticed(l10n),
          const SizedBox(height: 16),
          _buildQuickActions(context, l10n),
          const SizedBox(height: 24),
          _buildDisclaimer(l10n),
        ],
      ),
    );
  }

  Widget _buildGreetingCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryPurple, AppTheme.softPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${_getGreeting(l10n)}, $_userName',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Menstrual Intelligence & Wellness Companion',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem(
                l10n.translate('cycle_day'),
                '$_cycleDay',
                Colors.white,
              ),
              _buildInfoItem(
                l10n.translate('expected_date'),
                _expectedDate,
                Colors.white70,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: color, fontSize: 14)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(AppLocalizations l10n) {
    Color badgeColor;
    String statusText;
    switch (_status) {
      case 'on_period':
        badgeColor = AppTheme.accentPink;
        statusText = l10n.translate('on_period');
        break;
      case 'cycle_delayed':
        badgeColor = Colors.orange;
        statusText = l10n.translate('cycle_delayed');
        break;
      case 'expected_soon':
        badgeColor = AppTheme.softPurple;
        statusText = l10n.translate('expected_soon');
        break;
      default:
        badgeColor = Colors.green;
        statusText = l10n.translate('cycle_regular');
    }

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: badgeColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          statusText,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildDelayedWarning(AppLocalizations l10n) {
    return Card(
      color: Colors.orange.shade50,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.orange),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: Colors.orange,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                '$_delay ${l10n.translate('overdue')}',
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWhatWeNoticed(AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.translate('what_we_noticed'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: _score / 100,
                      minHeight: 8,
                      backgroundColor: AppTheme.lightPurple,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryPurple,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$_score/100',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryPurple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_observations.isEmpty)
              const Text(
                'Keep logging daily to see patterns in your cycle.',
                style: TextStyle(color: AppTheme.textLight),
              )
            else
              ..._observations.map(
                (o) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        color: AppTheme.primaryPurple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(o)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, AppLocalizations l10n) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildActionItem(Icons.edit_note, l10n.translate('tracker'), () {
          final state = context.findAncestorStateOfType<MainScreenState>();
          state?.switchTab(1);
        }),
        _buildActionItem(Icons.insights, l10n.translate('insights'), () {
          final state = context.findAncestorStateOfType<MainScreenState>();
          state?.switchTab(2);
        }),
        _buildActionItem(
          Icons.chat_bubble_outline,
          l10n.translate('penny'),
          () {
            final state = context.findAncestorStateOfType<MainScreenState>();
            state?.switchTab(3);
          },
        ),
        _buildActionItem(Icons.favorite_border, l10n.translate('care'), () {
          final state = context.findAncestorStateOfType<MainScreenState>();
          state?.switchTab(4);
        }),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: AppTheme.lightPurple,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppTheme.primaryPurple),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisclaimer(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        l10n.translate('disclaimer'),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
      ),
    );
  }
}
