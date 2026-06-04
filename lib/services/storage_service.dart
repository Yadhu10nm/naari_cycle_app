import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cycle_data.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // User Profile
  static Future<void> saveUserName(String name) async {
    await _prefs.setString('user_name', name);
  }

  static String getUserName() {
    return _prefs.getString('user_name') ?? '';
  }

  static Future<void> saveLanguageCode(String code) async {
    await _prefs.setString('language_code', code);
  }

  static String getLanguageCode() {
    return _prefs.getString('language_code') ?? 'en';
  }

  static Future<void> saveLastPeriodDate(String date) async {
    await _prefs.setString('last_period_date', date);
  }

  static String getLastPeriodDate() {
    return _prefs.getString('last_period_date') ?? '';
  }

  static Future<void> saveCycleLength(int length) async {
    await _prefs.setInt('cycle_length', length);
  }

  static int getCycleLength() {
    return _prefs.getInt('cycle_length') ?? 28;
  }

  static Future<void> setOnboarded(bool value) async {
    await _prefs.setBool('onboarded', value);
  }

  static bool isOnboarded() {
    return _prefs.getBool('onboarded') ?? false;
  }

  // Logs
  static Future<void> saveDailyLog(DailyLog log) async {
    List<DailyLog> logs = getDailyLogs();
    int index = logs.indexWhere((l) => l.date == log.date);
    if (index != -1) {
      logs[index] = log;
    } else {
      logs.add(log);
    }
    logs.sort((a, b) => a.date.compareTo(b.date));

    List<String> jsonLogs = logs.map((l) => jsonEncode(l.toJson())).toList();
    await _prefs.setStringList('daily_logs', jsonLogs);
    await _syncLastPeriodFromLogs(logs);
  }

  static List<DailyLog> getDailyLogs() {
    List<String>? jsonLogs = _prefs.getStringList('daily_logs');
    if (jsonLogs == null) return [];
    final logs = jsonLogs.map((l) => DailyLog.fromJson(jsonDecode(l))).toList();
    logs.sort((a, b) => b.date.compareTo(a.date));
    return logs;
  }

  static DailyLog? getDailyLogForDate(String date) {
    List<DailyLog> logs = getDailyLogs();
    try {
      return logs.firstWhere((l) => l.date == date);
    } catch (_) {
      return null;
    }
  }

  static Future<void> deleteDailyLog(String date) async {
    final logs = getDailyLogs()..removeWhere((log) => log.date == date);
    logs.sort((a, b) => a.date.compareTo(b.date));
    await _prefs.setStringList(
      'daily_logs',
      logs.map((log) => jsonEncode(log.toJson())).toList(),
    );
    await _syncLastPeriodFromLogs(logs);
  }

  static Future<void> saveWeeklyLog(WeeklyLog log) async {
    List<WeeklyLog> logs = getWeeklyLogs();
    int index = logs.indexWhere((l) => l.weekStart == log.weekStart);
    if (index != -1) {
      logs[index] = log;
    } else {
      logs.add(log);
    }
    List<String> jsonLogs = logs.map((l) => jsonEncode(l.toJson())).toList();
    await _prefs.setStringList('weekly_logs', jsonLogs);
  }

  static List<WeeklyLog> getWeeklyLogs() {
    List<String>? jsonLogs = _prefs.getStringList('weekly_logs');
    if (jsonLogs == null) return [];
    final logs = jsonLogs
        .map((l) => WeeklyLog.fromJson(jsonDecode(l)))
        .toList();
    logs.sort((a, b) => b.weekStart.compareTo(a.weekStart));
    return logs;
  }

  static Future<void> saveMedicationLog(MedicationLog log) async {
    final logs = getMedicationLogs();
    final index = logs.indexWhere((item) => item.id == log.id);
    if (index >= 0) {
      logs[index] = log;
    } else {
      logs.add(log);
    }
    logs.sort((a, b) => b.date.compareTo(a.date));
    await _prefs.setStringList(
      'medication_logs',
      logs.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }

  static List<MedicationLog> getMedicationLogs() {
    final jsonLogs = _prefs.getStringList('medication_logs');
    if (jsonLogs == null) return [];
    final logs = jsonLogs
        .map((item) => MedicationLog.fromJson(jsonDecode(item)))
        .toList();
    logs.sort((a, b) => b.date.compareTo(a.date));
    return logs;
  }

  static Future<void> deleteMedicationLog(String id) async {
    final logs = getMedicationLogs()..removeWhere((item) => item.id == id);
    await _prefs.setStringList(
      'medication_logs',
      logs.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }

  static String exportData() {
    final payload = {
      'profile': {
        'name': getUserName(),
        'languageCode': getLanguageCode(),
        'cycleLength': getCycleLength(),
        'lastPeriodDate': getLastPeriodDate(),
        'onboarded': isOnboarded(),
      },
      'dailyLogs': getDailyLogs().map((log) => log.toJson()).toList(),
      'weeklyLogs': getWeeklyLogs().map((log) => log.toJson()).toList(),
      'medicationLogs': getMedicationLogs().map((log) => log.toJson()).toList(),
      'exportedAt': DateTime.now().toIso8601String(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  static Future<void> _syncLastPeriodFromLogs(List<DailyLog> logs) async {
    final periodLogs = logs.where((log) => log.periodStarted).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    if (periodLogs.isEmpty) {
      await _prefs.remove('last_period_date');
      return;
    }
    await saveLastPeriodDate(periodLogs.last.date);
  }

  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
