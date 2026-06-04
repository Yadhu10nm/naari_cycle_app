import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/insight_engine.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/cycle_calculator.dart';
import '../localization/app_localizations.dart';

class CareScreen extends StatelessWidget {
  const CareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildBanner(),
        const SizedBox(height: 16),
        _buildSummaryCard(l10n),
        const SizedBox(height: 16),
        _buildEducationTrustLinks(context),
        const SizedBox(height: 16),
        _buildConsultationTips(l10n),
        const SizedBox(height: 16),
        _buildWhenToSeekHelp(l10n),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => _shareSummary(context, l10n),
          icon: const Icon(Icons.content_copy),
          label: Text(l10n.translate('share_summary')),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.translate('disclaimer'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
        ),
      ],
    );
  }

  Widget _buildBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.softPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(Icons.health_and_safety, color: Colors.white, size: 40),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              'Care support helps you prepare, explain patterns, and ask clearer questions.',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(AppLocalizations l10n) {
    final logs = StorageService.getDailyLogs();
    final weeklyLogs = StorageService.getWeeklyLogs();
    final meds = StorageService.getMedicationLogs();
    final lastDate = StorageService.getLastPeriodDate();
    final cycleLen = StorageService.getCycleLength();
    final delay = CycleCalculator.getDelayDays(lastDate, cycleLen);
    final patterns = InsightEngine.patternFindings(
      dailyLogs: logs,
      weeklyLogs: weeklyLogs,
      cycleLength: cycleLen,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.translate('care_summary'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Generated from your saved logs. You can copy this for a care conversation.',
              style: TextStyle(color: AppTheme.textLight),
            ),
            const Divider(height: 24),
            _summaryItem(
              'Last period date',
              lastDate.isEmpty ? 'Not set' : lastDate,
            ),
            _summaryItem(
              'Cycle status',
              delay > 0
                  ? '$delay days later than estimate'
                  : 'No current delay estimate',
            ),
            _summaryItem('Average pain', _calcAvgPain(logs)),
            _summaryItem('Recent symptoms', _recentSymptoms(logs)),
            _summaryItem(
              'Medication logs',
              meds.isEmpty ? 'None saved' : '${meds.length} saved',
            ),
            const SizedBox(height: 12),
            Text(
              'Key observation',
              style: const TextStyle(color: AppTheme.textLight),
            ),
            const SizedBox(height: 4),
            Text(
              patterns.first,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  String _calcAvgPain(List<dynamic> logs) {
    if (logs.isEmpty) return 'No pain logs';
    double avg =
        logs.map((l) => l.painLevel).reduce((a, b) => a + b) / logs.length;
    return '${avg.toStringAsFixed(1)}/5';
  }

  String _recentSymptoms(List<dynamic> logs) {
    final symptoms = logs
        .take(7)
        .expand((l) => l.symptoms as List<String>)
        .where((item) => item != 'None')
        .toSet();
    return symptoms.isEmpty ? 'None recently' : symptoms.join(', ');
  }

  Widget _summaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: AppTheme.textLight),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationTrustLinks(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _linkCard(
            icon: Icons.menu_book_outlined,
            title: 'Learn',
            body: 'Short awareness guides',
            onTap: () => Navigator.pushNamed(context, '/learn'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _linkCard(
            icon: Icons.verified_user_outlined,
            title: 'Privacy',
            body: 'Export or delete data',
            onTap: () => Navigator.pushNamed(context, '/privacy'),
          ),
        ),
      ],
    );
  }

  Widget _linkCard({
    required IconData icon,
    required String title,
    required String body,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppTheme.primaryPurple),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                body,
                style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConsultationTips(AppLocalizations l10n) {
    return _buildExpandableCard(
      l10n.translate('consultation_tips'),
      Icons.lightbulb_outline,
      [
        'Bring your last 3 months of cycle dates if available.',
        'Mention pain level, flow, mood, sleep, stress, and medication notes.',
        'Share what changed before early, delayed, skipped, or irregular cycles.',
        'Ask what patterns are worth monitoring next.',
      ],
    );
  }

  Widget _buildWhenToSeekHelp(AppLocalizations l10n) {
    return _buildExpandableCard(
      l10n.translate('when_to_seek_help'),
      Icons.report_problem_outlined,
      [
        'Pain feels severe or affects daily activities.',
        'Bleeding feels unusually heavy or concerning.',
        'Bleeding happens between periods or after sex.',
        'Cycles are repeatedly very early, delayed, skipped, or worrying to you.',
      ],
    );
  }

  Widget _buildExpandableCard(String title, IconData icon, List<String> tips) {
    return Card(
      child: ExpansionTile(
        leading: Icon(icon, color: AppTheme.primaryPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        children: tips
            .map(
              (tip) => ListTile(
                leading: const Icon(
                  Icons.circle,
                  size: 8,
                  color: AppTheme.softPurple,
                ),
                title: Text(tip, style: const TextStyle(fontSize: 14)),
              ),
            )
            .toList(),
      ),
    );
  }

  void _shareSummary(BuildContext context, AppLocalizations l10n) {
    final logs = StorageService.getDailyLogs();
    final meds = StorageService.getMedicationLogs();
    final lastDate = StorageService.getLastPeriodDate();
    final cycleLen = StorageService.getCycleLength();
    final delay = CycleCalculator.getDelayDays(lastDate, cycleLen);

    final summary = [
      'Naari Cycle Care Summary',
      'Name: ${StorageService.getUserName()}',
      'Last period: ${lastDate.isEmpty ? 'Not set' : lastDate}',
      'Cycle estimate: ${delay > 0 ? '$delay days later than estimate' : 'No current delay estimate'}',
      'Average pain: ${_calcAvgPain(logs)}',
      'Recent symptoms: ${_recentSymptoms(logs)}',
      'Medication logs: ${meds.isEmpty ? 'None saved' : meds.map((m) => '${m.name} ${m.dosage} ${m.frequency}'.trim()).join('; ')}',
      'Note: This is an auto-generated awareness summary, not a diagnosis.',
    ].join('\n');

    Clipboard.setData(ClipboardData(text: summary));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.translate('summary_copied')),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }
}
