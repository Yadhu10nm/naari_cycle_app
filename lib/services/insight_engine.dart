import '../models/cycle_data.dart';
import '../utils/cycle_calculator.dart';

class InsightEngine {
  static List<String> dailySnapshot({
    required String userName,
    required List<DailyLog> dailyLogs,
    required List<WeeklyLog> weeklyLogs,
    required int cycleLength,
    required String lastPeriodDate,
  }) {
    final today = CycleCalculator.formatDate(DateTime.now());
    final todayLog = _logForDate(dailyLogs, today);
    final delay = CycleCalculator.getDelayDays(lastPeriodDate, cycleLength);
    final name = userName.trim().isEmpty ? 'there' : userName.trim();
    final snapshot = <String>[
      delay > 0
          ? 'Hi $name, your cycle is $delay day${delay == 1 ? '' : 's'} later than the current estimate.'
          : 'Hi $name, today is cycle day ${CycleCalculator.getCycleDay(lastPeriodDate)}.',
    ];

    if (todayLog != null) {
      if (todayLog.energy == 'low') {
        snapshot.add(
          'Your energy log is low today, so a lighter plan may feel better.',
        );
      } else if (todayLog.painLevel >= 3) {
        snapshot.add(
          'You logged stronger cramps today. Warmth, rest, and gentle movement may support comfort.',
        );
      } else if (todayLog.hydration == 'low') {
        snapshot.add(
          'Hydration is running low today. A small water reminder can support your routine.',
        );
      } else {
        snapshot.add(
          'Your daily log is saved. Keep the pattern going for clearer insights.',
        );
      }
    } else {
      snapshot.add(
        'A quick log today will make your next insight more personal.',
      );
    }

    final latestWeekly = weeklyLogs.isEmpty ? null : weeklyLogs.first;
    if (latestWeekly?.stressLevel == 'high') {
      snapshot.add(
        'Stress was marked high this week. Try one small calming action today.',
      );
    } else if (latestWeekly?.movement == 'regular') {
      snapshot.add('Your movement routine looks consistent this week.');
    } else {
      snapshot.add('Small, steady habits matter more than perfect tracking.');
    }

    return snapshot;
  }

  static int cycleHealthScore(
    List<DailyLog> dailyLogs,
    List<WeeklyLog> weeklyLogs,
  ) {
    if (dailyLogs.isEmpty && weeklyLogs.isEmpty) return 62;
    var score = 58;
    final recentDaily = dailyLogs.take(14).toList();
    final recentWeekly = weeklyLogs.take(4).toList();

    final lowEnergy = recentDaily.where((log) => log.energy == 'low').length;
    final highPain = recentDaily.where((log) => log.painLevel >= 3).length;
    final hydrated = recentDaily.where((log) => log.hydration == 'good').length;
    final movement = recentDaily
        .where((log) => log.movement == 'moderate' || log.movement == 'regular')
        .length;

    score += hydrated * 2;
    score += movement * 2;
    score -= lowEnergy * 2;
    score -= highPain * 2;

    for (final log in recentWeekly) {
      if (log.sleepPattern == 'good') score += 5;
      if (log.sleepPattern == 'poor') score -= 5;
      if (log.stressLevel == 'high') score -= 5;
      if (log.hydration == 'good') score += 4;
      if (log.movement == 'regular') score += 4;
      if (log.foodHabits == 'balanced') score += 4;
    }

    return score.clamp(0, 100).toInt();
  }

  static List<String> patternFindings({
    required List<DailyLog> dailyLogs,
    required List<WeeklyLog> weeklyLogs,
    required int cycleLength,
  }) {
    final findings = <String>[];
    final recentDaily = dailyLogs.take(21).toList();
    final delaySensitiveLogs = recentDaily
        .where(
          (log) => log.stressIncreased == true || log.stressLevel == 'high',
        )
        .length;
    final highCrampLowHydration = recentDaily
        .where((log) => log.painLevel >= 3 && log.hydration == 'low')
        .length;
    final lowSleepBeforeSymptoms = recentDaily
        .where(
          (log) =>
              log.sleepChanged == true &&
              log.symptoms.isNotEmpty &&
              !log.symptoms.contains('None'),
        )
        .length;
    final activeGoodEnergy = recentDaily
        .where(
          (log) =>
              (log.movement == 'moderate' || log.movement == 'regular') &&
              log.energy == 'high',
        )
        .length;
    final variability = CycleCalculator.getCycleVariability(dailyLogs);
    final startsThisMonth = CycleCalculator.countPeriodStartsInMonth(
      dailyLogs,
      DateTime.now(),
    );

    if (delaySensitiveLogs >= 2) {
      findings.add(
        'Stress levels appeared higher around recent cycle changes.',
      );
    }
    if (highCrampLowHydration >= 1) {
      findings.add('Hydration tended to drop on stronger cramp days.');
    }
    if (lowSleepBeforeSymptoms >= 2) {
      findings.add('Sleep changes showed up near recent symptom logs.');
    }
    if (activeGoodEnergy >= 2) {
      findings.add('Energy looked better on days with regular movement.');
    }
    if (variability >= 8) {
      findings.add(
        'Cycle length varied by $variability days across logged cycles.',
      );
    }
    if (startsThisMonth > 1) {
      findings.add('More than one period start was logged this month.');
    }
    if (findings.isEmpty) {
      final timing = CycleCalculator.describeTiming(dailyLogs, cycleLength);
      findings.add(timing);
      findings.add(
        'Keep adding sleep, stress, hydration, and symptom details to reveal stronger patterns.',
      );
    }

    return findings;
  }

  static List<String> monthlyUnderstanding(
    List<DailyLog> dailyLogs,
    List<WeeklyLog> weeklyLogs,
  ) {
    final summaries = <String>[];
    final now = DateTime.now();
    final currentMonthLogs = dailyLogs.where((log) {
      final date = CycleCalculator.parseDate(log.date);
      return date.year == now.year && date.month == now.month;
    }).toList();
    final previousMonth = DateTime(now.year, now.month - 1);
    final previousMonthLogs = dailyLogs.where((log) {
      final date = CycleCalculator.parseDate(log.date);
      return date.year == previousMonth.year &&
          date.month == previousMonth.month;
    }).toList();

    summaries.add(
      'This month has ${currentMonthLogs.length} daily log${currentMonthLogs.length == 1 ? '' : 's'} so far.',
    );
    if (previousMonthLogs.isNotEmpty) {
      final currentPain = _averagePain(currentMonthLogs);
      final previousPain = _averagePain(previousMonthLogs);
      if (currentPain < previousPain) {
        summaries.add('Average pain is lower than the previous month.');
      } else if (currentPain > previousPain) {
        summaries.add('Pain logs are higher than the previous month.');
      } else {
        summaries.add('Pain levels look similar to the previous month.');
      }
    }

    final recurringSymptoms = _topSymptoms(dailyLogs.take(45).toList());
    if (recurringSymptoms.isNotEmpty) {
      summaries.add('Recurring symptoms: ${recurringSymptoms.join(', ')}.');
    }

    final consistentWeeks = weeklyLogs
        .take(4)
        .where((log) => log.sleepPattern == 'good' || log.hydration == 'good')
        .length;
    if (consistentWeeks >= 2) {
      summaries.add(
        'Recent weekly logs show improving consistency in rest or hydration.',
      );
    }

    return summaries;
  }

  static List<String> timelineEvents(List<DailyLog> dailyLogs) {
    final events = <String>[];
    for (final log in dailyLogs.take(12)) {
      final details = <String>[];
      if (log.periodStarted) details.add('period');
      if (log.painLevel >= 3) details.add('cramps ${log.painLevel}/5');
      if (log.energy == 'low') details.add('low energy');
      if (log.mood == 'anxious' || log.mood == 'sad') details.add(log.mood);
      if (details.isNotEmpty) {
        events.add('${log.date}: ${details.join(', ')}');
      }
    }
    if (events.isEmpty) {
      events.add('No major body pattern events logged yet.');
    }
    return events;
  }

  static List<String> achievements(
    List<DailyLog> dailyLogs,
    List<WeeklyLog> weeklyLogs,
  ) {
    final badges = <String>[];
    if (dailyLogs.length >= 7) badges.add('Consistency Champion');
    if (weeklyLogs.length >= 2) badges.add('Healthy Habit Builder');
    if (patternFindings(
          dailyLogs: dailyLogs,
          weeklyLogs: weeklyLogs,
          cycleLength: 28,
        ).length >=
        3) {
      badges.add('Insight Seeker');
    }
    if (dailyLogs.any(
      (log) => log.symptoms.isNotEmpty && !log.symptoms.contains('None'),
    )) {
      badges.add('Wellness Explorer');
    }
    if (badges.isEmpty) badges.add('First Step Logged');
    return badges;
  }

  static String personalizedSuggestion({
    required List<DailyLog> dailyLogs,
    required List<WeeklyLog> weeklyLogs,
    required List<MedicationLog> medicationLogs,
  }) {
    final today = CycleCalculator.formatDate(DateTime.now());
    final todayLog = _logForDate(dailyLogs, today);
    final recent = dailyLogs.take(7).toList();

    if (todayLog?.energy == 'low' ||
        recent.where((log) => log.energy == 'low').length >= 2) {
      return 'You recently logged fatigue. Iron-rich foods like spinach, lentils, dates, and eggs may support energy.';
    }
    if (todayLog?.painLevel != null && todayLog!.painLevel >= 3) {
      return 'You logged stronger cramps. A warm pack and gentle stretching may support comfort.';
    }
    if (todayLog?.hydration == 'low') {
      return 'Hydration was low in your log. Try a small water reminder today.';
    }
    if (medicationLogs.isNotEmpty) {
      return 'Your medication history is saved. Keep dosage notes clear for future care conversations.';
    }
    if (weeklyLogs.isNotEmpty && weeklyLogs.first.stressLevel == 'high') {
      return 'Stress was high this week. A two-minute breathing pause may help you reset.';
    }
    return 'A short daily log will help Naari Cycle understand your body patterns more clearly.';
  }

  static DailyLog? _logForDate(List<DailyLog> logs, String date) {
    for (final log in logs) {
      if (log.date == date) return log;
    }
    return null;
  }

  static double _averagePain(List<DailyLog> logs) {
    if (logs.isEmpty) return 0;
    return logs.map((log) => log.painLevel).reduce((a, b) => a + b) /
        logs.length;
  }

  static List<String> _topSymptoms(List<DailyLog> logs) {
    final counts = <String, int>{};
    for (final log in logs) {
      for (final symptom in log.symptoms) {
        if (symptom == 'None') continue;
        counts[symptom] = (counts[symptom] ?? 0) + 1;
      }
    }
    final entries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(3).map((entry) => entry.key).toList();
  }
}
