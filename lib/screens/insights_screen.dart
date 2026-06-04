import 'package:flutter/material.dart';
import '../services/insight_engine.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/cycle_calculator.dart';
import '../localization/app_localizations.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  final Set<int> _revealedCards = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dailyLogs = StorageService.getDailyLogs();
    final weeklyLogs = StorageService.getWeeklyLogs();
    final cycleLength = StorageService.getCycleLength();
    final delay = CycleCalculator.getDelayDays(
      StorageService.getLastPeriodDate(),
      cycleLength,
    );
    final score = InsightEngine.cycleHealthScore(dailyLogs, weeklyLogs);
    final patterns = InsightEngine.patternFindings(
      dailyLogs: dailyLogs,
      weeklyLogs: weeklyLogs,
      cycleLength: cycleLength,
    );
    final monthly = InsightEngine.monthlyUnderstanding(dailyLogs, weeklyLogs);
    final timeline = InsightEngine.timelineEvents(dailyLogs);
    final badges = InsightEngine.achievements(dailyLogs, weeklyLogs);

    return RefreshIndicator(
      onRefresh: () async => setState(() {}),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeaderCard(l10n, delay, dailyLogs.length, score),
          const SizedBox(height: 16),
          if (dailyLogs.length < 3)
            _buildNoData()
          else ...[
            _buildPatternIntelligence(patterns),
            const SizedBox(height: 16),
            _buildMonthlyUnderstanding(monthly),
            const SizedBox(height: 16),
            _buildTimeline(timeline),
            const SizedBox(height: 16),
            _buildRevealSection(patterns),
            const SizedBox(height: 16),
            _buildWellnessJourney(score, badges),
          ],
          const SizedBox(height: 24),
          Text(
            l10n.translate('disclaimer'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(
    AppLocalizations l10n,
    int delay,
    int logCount,
    int score,
  ) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.softPurple, AppTheme.primaryPurple],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Menstrual Intelligence',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            delay > 0
                ? '$delay ${l10n.translate('overdue')}'
                : 'Based on $logCount saved log${logCount == 1 ? '' : 's'}',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _scoreRing(score),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'Cycle Health Score blends rest, hydration, movement, stress, and consistency. It is a wellness signal, not a medical result.',
                  style: TextStyle(color: Colors.white, height: 1.35),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _scoreRing(int score) {
    return SizedBox(
      width: 86,
      height: 86,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: score / 100,
            strokeWidth: 8,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          Text(
            '$score',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoData() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: const [
            Icon(
              Icons.insights_outlined,
              size: 64,
              color: AppTheme.lightPurple,
            ),
            SizedBox(height: 16),
            Text(
              'Your insights are getting ready',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Save at least 3 daily logs to unlock pattern intelligence, monthly understanding, and reveal cards.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatternIntelligence(List<String> patterns) {
    return _insightCard(
      title: 'Pattern Intelligence',
      icon: Icons.auto_graph,
      subtitle: 'Hidden relationships between lifestyle and cycle signals',
      children: patterns.map((text) => _insightBullet(text)).toList(),
    );
  }

  Widget _buildMonthlyUnderstanding(List<String> monthly) {
    return _insightCard(
      title: 'Monthly Understanding',
      icon: Icons.calendar_month,
      subtitle: 'Recurring trends across months',
      children: monthly.map((text) => _insightBullet(text)).toList(),
    );
  }

  Widget _buildTimeline(List<String> events) {
    return _insightCard(
      title: 'Body Pattern Timeline',
      icon: Icons.timeline,
      subtitle: 'Recent symptoms, mood, energy, and cycle events',
      children: events.map((event) {
        final parts = event.split(': ');
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.circle, size: 10, color: AppTheme.primaryPurple),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: parts.first,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: parts.length > 1
                            ? '  ${parts.sublist(1).join(': ')}'
                            : '',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRevealSection(List<String> patterns) {
    final reveals = [
      patterns.first,
      patterns.length > 1
          ? patterns[1]
          : 'Your recent patterns reveal more when you log daily context.',
      InsightEngine.personalizedSuggestion(
        dailyLogs: StorageService.getDailyLogs(),
        weeklyLogs: StorageService.getWeeklyLogs(),
        medicationLogs: StorageService.getMedicationLogs(),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Insight Reveal Cards',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...List.generate(
          reveals.length,
          (index) => _revealCard(index, reveals[index]),
        ),
      ],
    );
  }

  Widget _revealCard(int index, String text) {
    final revealed = _revealedCards.contains(index);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: revealed ? Colors.white : AppTheme.primaryPurple,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.lightPurple),
      ),
      child: ListTile(
        leading: Icon(
          revealed ? Icons.lightbulb_outline : Icons.touch_app,
          color: revealed ? AppTheme.primaryPurple : Colors.white,
        ),
        title: Text(
          revealed
              ? text
              : index == 0
              ? 'We discovered something interesting...'
              : 'Tap to uncover a new body insight...',
          style: TextStyle(
            color: revealed ? AppTheme.textDark : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        onTap: () => setState(() => _revealedCards.add(index)),
      ),
    );
  }

  Widget _buildWellnessJourney(int score, List<String> badges) {
    return _insightCard(
      title: 'Wellness Journey',
      icon: Icons.emoji_events_outlined,
      subtitle: 'Progress indicators and achievement badges',
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: score / 100,
            minHeight: 10,
            backgroundColor: AppTheme.lightPurple,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppTheme.primaryPurple,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: badges
              .map(
                (badge) => Chip(
                  label: Text(badge),
                  avatar: const Icon(
                    Icons.star,
                    size: 16,
                    color: AppTheme.primaryPurple,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _insightCard({
    required String title,
    required IconData icon,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.lightPurple,
                  child: Icon(icon, color: AppTheme.primaryPurple),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _insightBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppTheme.primaryPurple,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(height: 1.35))),
        ],
      ),
    );
  }
}
