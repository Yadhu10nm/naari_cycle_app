import '../localization/app_localizations.dart';
import '../models/cycle_data.dart';
import '../utils/cycle_calculator.dart';
import 'insight_engine.dart';
import 'storage_service.dart';

class PennyMessage {
  final String text;
  final bool isUser;
  final List<String>? quickActions;

  PennyMessage({required this.text, required this.isUser, this.quickActions});
}

class PennyService {
  static List<PennyMessage> getInitialMessages(AppLocalizations l10n) {
    String name = StorageService.getUserName();
    String lastDate = StorageService.getLastPeriodDate();
    int cycleLen = StorageService.getCycleLength();
    int delay = CycleCalculator.getDelayDays(lastDate, cycleLen);
    final dailyLogs = StorageService.getDailyLogs();
    final weeklyLogs = StorageService.getWeeklyLogs();

    // Check if user is currently on period from logs
    bool onPeriod = StorageService.getDailyLogs().any(
      (log) =>
          log.date == CycleCalculator.formatDate(DateTime.now()) &&
          log.periodStarted,
    );

    String statusKey = 'penny_status_regular';
    Map<String, String> args = {};
    if (onPeriod) {
      statusKey = 'penny_status_on';
    } else if (delay > 0) {
      statusKey = 'penny_status_delayed';
      args = {'days': delay.toString()};
    } else if (delay >= -3) {
      statusKey = 'penny_status_soon';
    }

    final snapshot = InsightEngine.dailySnapshot(
      userName: name,
      dailyLogs: dailyLogs,
      weeklyLogs: weeklyLogs,
      cycleLength: cycleLen,
      lastPeriodDate: lastDate,
    );

    return [
      PennyMessage(
        text: l10n.translate('penny_greeting', arguments: {'name': name}),
        isUser: false,
      ),
      PennyMessage(
        text: l10n.translate(statusKey, arguments: args),
        isUser: false,
      ),
      PennyMessage(
        text: snapshot.length > 1 ? snapshot[1] : snapshot.first,
        isUser: false,
      ),
    ];
  }

  static PennyMessage getResponse(String userText, AppLocalizations l10n) {
    String text = userText.toLowerCase();
    final dailyLogs = StorageService.getDailyLogs();
    final weeklyLogs = StorageService.getWeeklyLogs();
    final medicationLogs = StorageService.getMedicationLogs();
    final latest = dailyLogs.isEmpty ? null : dailyLogs.first;
    final delay = CycleCalculator.getDelayDays(
      StorageService.getLastPeriodDate(),
      StorageService.getCycleLength(),
    );

    if (_contains(text, [
      'delay',
      'late',
      'missed',
      'dekh',
      'deri',
      'vaika',
      'vilamba',
    ])) {
      final stressNote = _recentStress(dailyLogs, weeklyLogs)
          ? ' Stress was also higher in your recent logs.'
          : '';
      final sleepNote = _recentSleepChange(dailyLogs, weeklyLogs)
          ? ' Sleep changes were logged recently too.'
          : '';
      final days = delay > 0
          ? ' Your current estimate is $delay day${delay == 1 ? '' : 's'} late.'
          : '';
      return PennyMessage(
        text:
            '$days$stressNote$sleepNote Keep logging for a few days. If this pattern feels unusual or worrying, consider professional guidance.'
                .trim(),
        isUser: false,
      );
    }
    if (_contains(text, [
      'anxious',
      'scared',
      'worried',
      'chinta',
      'bhayam',
      'atanka',
    ])) {
      return PennyMessage(
        text:
            'That feeling makes sense. Try one small calming action now: slow breathing, a short walk, or writing what changed today.',
        isUser: false,
      );
    }
    if (_contains(text, [
      'food',
      'diet',
      'iron',
      'nutrition',
      'khana',
      'bhakshanam',
      'ahara',
    ])) {
      if (latest?.energy == 'low' || _recentLowEnergy(dailyLogs)) {
        return PennyMessage(
          text:
              'You recently logged fatigue. Iron-rich foods like spinach, lentils, dates, and eggs may support energy.',
          isUser: false,
        );
      }
      return PennyMessage(
        text:
            'For cycle support, aim for steady meals, protein, iron-rich foods, and water. Your logs will show what works best for you.',
        isUser: false,
      );
    }
    if (_contains(text, [
      'sleep',
      'rest',
      'tired',
      'neend',
      'urakkam',
      'nidre',
    ])) {
      final energy = latest?.energy == 'low'
          ? ' Your latest energy log was low.'
          : '';
      return PennyMessage(
        text:
            '$energy A consistent sleep window and a lighter evening routine may support tomorrow\'s energy.'
                .trim(),
        isUser: false,
      );
    }
    if (_contains(text, [
      'stress',
      'tension',
      'pressure',
      'manasik',
      'ottham',
      'ottada',
    ])) {
      return PennyMessage(
        text:
            'Recent stress entries can matter for cycle patterns. Try logging what triggered it, then choose one low-effort reset today.',
        isUser: false,
      );
    }
    if (_contains(text, [
      'exercise',
      'routine',
      'hydration',
      'vyayam',
      'jalam',
      'neeru',
    ])) {
      if (latest?.energy == 'low') {
        return PennyMessage(
          text:
              'A short walk or gentle stretching may fit better today because your recent energy log is low.',
          isUser: false,
        );
      }
      if (latest?.hydration == 'low') {
        return PennyMessage(
          text:
              'Hydration was low in your latest log. Start with one glass of water and keep it simple.',
          isUser: false,
        );
      }
      return PennyMessage(
        text:
            'Steady hydration and light movement can make your logs easier to understand over time.',
        isUser: false,
      );
    }
    if (_contains(text, ['pain', 'cramps', 'ache', 'dard', 'vedana', 'novu'])) {
      final pain = latest?.painLevel ?? 0;
      if (pain >= 3) {
        return PennyMessage(
          text:
              'You logged cramps at $pain/5 recently. Warmth, rest, and gentle stretching may support comfort. Seek help if pain feels severe.',
          isUser: false,
        );
      }
      return PennyMessage(
        text:
            'For cramps, track timing, intensity, flow, and anything that helps. That pattern is useful for future care conversations.',
        isUser: false,
      );
    }
    if (_contains(text, [
      'bloating',
      'nausea',
      'symptoms',
      'lakshan',
      'vayar',
      'hotte',
    ])) {
      final symptoms = _recentSymptoms(dailyLogs);
      return PennyMessage(
        text: symptoms.isEmpty
            ? 'Log symptoms with sleep, stress, food, and hydration so we can spot patterns.'
            : 'Recently logged: ${symptoms.join(', ')}. Add notes about timing and intensity to make this clearer.',
        isUser: false,
      );
    }
    if (_contains(text, [
      'medicine',
      'medication',
      'tablet',
      'supplement',
      'dose',
    ])) {
      if (medicationLogs.isEmpty) {
        return PennyMessage(
          text:
              'You can save medication name, dosage, frequency, and notes in Tracker > Medication.',
          isUser: false,
        );
      }
      return PennyMessage(
        text:
            'Your latest medication log is ${medicationLogs.first.name} (${medicationLogs.first.dosage}). Keep notes factual for care visits.',
        isUser: false,
      );
    }
    if (_contains(text, ['doctor', 'gyne', 'consult', 'vaidya'])) {
      return PennyMessage(
        text:
            'If symptoms feel severe, unusual, or worrying, a gynecologist can guide you. Care has a summary you can copy for the visit.',
        isUser: false,
      );
    }

    return PennyMessage(
      text: InsightEngine.personalizedSuggestion(
        dailyLogs: dailyLogs,
        weeklyLogs: weeklyLogs,
        medicationLogs: medicationLogs,
      ),
      isUser: false,
    );
  }

  static bool _contains(String text, List<String> keywords) {
    for (var kw in keywords) {
      if (text.contains(kw)) return true;
    }
    return false;
  }

  static bool _recentStress(
    List<DailyLog> dailyLogs,
    List<WeeklyLog> weeklyLogs,
  ) {
    return dailyLogs
            .take(7)
            .any(
              (log) => log.stressIncreased == true || log.stressLevel == 'high',
            ) ||
        (weeklyLogs.isNotEmpty && weeklyLogs.first.stressLevel == 'high');
  }

  static bool _recentSleepChange(
    List<DailyLog> dailyLogs,
    List<WeeklyLog> weeklyLogs,
  ) {
    return dailyLogs
            .take(7)
            .any(
              (log) => log.sleepChanged == true || log.sleepQuality == 'poor',
            ) ||
        (weeklyLogs.isNotEmpty && weeklyLogs.first.sleepPattern == 'poor');
  }

  static bool _recentLowEnergy(List<DailyLog> dailyLogs) {
    return dailyLogs.take(7).where((log) => log.energy == 'low').length >= 2;
  }

  static List<String> _recentSymptoms(List<DailyLog> dailyLogs) {
    final symptoms = <String>{};
    for (final log in dailyLogs.take(7)) {
      for (final symptom in log.symptoms) {
        if (symptom != 'None') symptoms.add(symptom);
      }
    }
    return symptoms.take(4).toList();
  }
}
