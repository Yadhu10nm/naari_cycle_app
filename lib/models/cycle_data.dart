class DailyLog {
  final String date;
  final bool periodStarted;
  final bool periodEnded;
  final String flowIntensity;
  final int painLevel;
  final String mood;
  final String energy;
  final String sleepQuality;
  final String stressLevel;
  final String hydration;
  final String movement;
  final String nutrition;
  final List<String> symptoms;
  final String notes;
  final bool? sleepChanged;
  final bool? stressIncreased;
  final bool? routineChanged;
  final bool? foodChanged;
  final bool? exerciseChanged;
  final bool? spottingOnly;

  DailyLog({
    required this.date,
    required this.periodStarted,
    required this.periodEnded,
    required this.flowIntensity,
    required this.painLevel,
    required this.mood,
    required this.energy,
    this.sleepQuality = 'fair',
    this.stressLevel = 'medium',
    this.hydration = 'normal',
    this.movement = 'light',
    this.nutrition = 'regular',
    required this.symptoms,
    required this.notes,
    this.sleepChanged,
    this.stressIncreased,
    this.routineChanged,
    this.foodChanged,
    this.exerciseChanged,
    this.spottingOnly,
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'periodStarted': periodStarted,
    'periodEnded': periodEnded,
    'flowIntensity': flowIntensity,
    'painLevel': painLevel,
    'mood': mood,
    'energy': energy,
    'sleepQuality': sleepQuality,
    'stressLevel': stressLevel,
    'hydration': hydration,
    'movement': movement,
    'nutrition': nutrition,
    'symptoms': symptoms,
    'notes': notes,
    'sleepChanged': sleepChanged,
    'stressIncreased': stressIncreased,
    'routineChanged': routineChanged,
    'foodChanged': foodChanged,
    'exerciseChanged': exerciseChanged,
    'spottingOnly': spottingOnly,
  };

  factory DailyLog.fromJson(Map<String, dynamic> json) => DailyLog(
    date: json['date'],
    periodStarted: json['periodStarted'] ?? false,
    periodEnded: json['periodEnded'] ?? false,
    flowIntensity: json['flowIntensity'] ?? 'none',
    painLevel: json['painLevel'] ?? 0,
    mood: json['mood'] ?? 'neutral',
    energy: json['energy'] ?? 'medium',
    sleepQuality: json['sleepQuality'] ?? 'fair',
    stressLevel: json['stressLevel'] ?? 'medium',
    hydration: json['hydration'] ?? 'normal',
    movement: json['movement'] ?? 'light',
    nutrition: json['nutrition'] ?? 'regular',
    symptoms: List<String>.from(json['symptoms'] ?? []),
    notes: json['notes'] ?? '',
    sleepChanged: json['sleepChanged'],
    stressIncreased: json['stressIncreased'],
    routineChanged: json['routineChanged'],
    foodChanged: json['foodChanged'],
    exerciseChanged: json['exerciseChanged'],
    spottingOnly: json['spottingOnly'],
  );
}

class MedicationLog {
  final String id;
  final String date;
  final String name;
  final String dosage;
  final String frequency;
  final String notes;

  MedicationLog({
    required this.id,
    required this.date,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.notes,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date,
    'name': name,
    'dosage': dosage,
    'frequency': frequency,
    'notes': notes,
  };

  factory MedicationLog.fromJson(Map<String, dynamic> json) => MedicationLog(
    id: json['id'] ?? '${json['date'] ?? ''}-${json['name'] ?? ''}',
    date: json['date'] ?? '',
    name: json['name'] ?? '',
    dosage: json['dosage'] ?? '',
    frequency: json['frequency'] ?? '',
    notes: json['notes'] ?? '',
  );
}

class WeeklyLog {
  final String weekStart;
  final String sleepPattern;
  final String stressLevel;
  final String hydration;
  final String foodHabits;
  final String movement;
  final String productivity;

  WeeklyLog({
    required this.weekStart,
    required this.sleepPattern,
    required this.stressLevel,
    required this.hydration,
    required this.foodHabits,
    required this.movement,
    required this.productivity,
  });

  Map<String, dynamic> toJson() => {
    'weekStart': weekStart,
    'sleepPattern': sleepPattern,
    'stressLevel': stressLevel,
    'hydration': hydration,
    'foodHabits': foodHabits,
    'movement': movement,
    'productivity': productivity,
  };

  factory WeeklyLog.fromJson(Map<String, dynamic> json) => WeeklyLog(
    weekStart: json['weekStart'],
    sleepPattern: json['sleepPattern'] ?? 'fair',
    stressLevel: json['stressLevel'] ?? 'medium',
    hydration: json['hydration'] ?? 'normal',
    foodHabits: json['foodHabits'] ?? 'regular',
    movement: json['movement'] ?? 'light',
    productivity: json['productivity'] ?? 'slightly',
  );
}
