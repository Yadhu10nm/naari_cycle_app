import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/cycle_data.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/cycle_calculator.dart';
import '../localization/app_localizations.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  DateTime _selectedDate = DateTime.now();
  bool _periodStarted = false;
  bool _periodEnded = false;
  String _flowIntensity = 'none';
  int _painLevel = 0;
  String _mood = 'neutral';
  String _energy = 'medium';
  String _sleepQuality = 'fair';
  String _stressLevel = 'medium';
  String _hydration = 'normal';
  String _movement = 'light';
  String _nutrition = 'regular';
  List<String> _selectedSymptoms = [];
  final TextEditingController _notesController = TextEditingController();

  bool? _sleepChanged;
  bool? _stressIncreased;
  bool? _routineChanged;
  bool? _foodChanged;
  bool? _exerciseChanged;
  bool? _spottingOnly;

  String _sleepPattern = 'fair';
  String _weeklyStressLevel = 'medium';
  String _weeklyHydration = 'normal';
  String _foodHabits = 'regular';
  String _weeklyMovement = 'light';
  String _productivity = 'slightly';

  DateTime _focusedMonth = DateTime.now();
  final List<String> _weekDays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

  final TextEditingController _medNameController = TextEditingController();
  final TextEditingController _medDosageController = TextEditingController();
  final TextEditingController _medNotesController = TextEditingController();
  String _medFrequency = 'As needed';
  MedicationLog? _editingMedication;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadDailyLogForDate(_selectedDate, notify: false);
    _loadWeeklyLog(_selectedDate, notify: false);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _notesController.dispose();
    _medNameController.dispose();
    _medDosageController.dispose();
    _medNotesController.dispose();
    super.dispose();
  }

  void _resetDailyForm() {
    _periodStarted = false;
    _periodEnded = false;
    _flowIntensity = 'none';
    _painLevel = 0;
    _mood = 'neutral';
    _energy = 'medium';
    _sleepQuality = 'fair';
    _stressLevel = 'medium';
    _hydration = 'normal';
    _movement = 'light';
    _nutrition = 'regular';
    _selectedSymptoms = [];
    _notesController.clear();
    _sleepChanged = null;
    _stressIncreased = null;
    _routineChanged = null;
    _foodChanged = null;
    _exerciseChanged = null;
    _spottingOnly = null;
  }

  void _loadDailyLogForDate(DateTime date, {bool notify = true}) {
    final dateStr = CycleCalculator.formatDate(date);
    final log = StorageService.getDailyLogForDate(dateStr);

    void apply() {
      _selectedDate = date;
      if (log == null) {
        _resetDailyForm();
      } else {
        _periodStarted = log.periodStarted;
        _periodEnded = log.periodEnded;
        _flowIntensity = log.flowIntensity;
        _painLevel = log.painLevel;
        _mood = log.mood;
        _energy = log.energy;
        _sleepQuality = log.sleepQuality;
        _stressLevel = log.stressLevel;
        _hydration = log.hydration;
        _movement = log.movement;
        _nutrition = log.nutrition;
        _selectedSymptoms = List.from(log.symptoms);
        _notesController.text = log.notes;
        _sleepChanged = log.sleepChanged;
        _stressIncreased = log.stressIncreased;
        _routineChanged = log.routineChanged;
        _foodChanged = log.foodChanged;
        _exerciseChanged = log.exerciseChanged;
        _spottingOnly = log.spottingOnly;
      }
    }

    if (notify) {
      setState(apply);
    } else {
      apply();
    }
  }

  void _loadWeeklyLog(DateTime date, {bool notify = true}) {
    final monday = CycleCalculator.getMondayOf(date);
    WeeklyLog? log;
    for (final item in StorageService.getWeeklyLogs()) {
      if (item.weekStart == monday) {
        log = item;
        break;
      }
    }

    void apply() {
      _sleepPattern = log?.sleepPattern ?? 'fair';
      _weeklyStressLevel = log?.stressLevel ?? 'medium';
      _weeklyHydration = log?.hydration ?? 'normal';
      _foodHabits = log?.foodHabits ?? 'regular';
      _weeklyMovement = log?.movement ?? 'light';
      _productivity = log?.productivity ?? 'slightly';
    }

    if (notify) {
      setState(apply);
    } else {
      apply();
    }
  }

  Future<void> _pickLogDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 730)),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppTheme.primaryPurple),
        ),
        child: child!,
      ),
    );
    if (date == null) return;
    _loadDailyLogForDate(date);
    _loadWeeklyLog(date);
  }

  Future<void> _saveLog() async {
    final date = CycleCalculator.formatDate(_selectedDate);
    final log = DailyLog(
      date: date,
      periodStarted: _periodStarted,
      periodEnded: _periodEnded,
      flowIntensity: _periodStarted ? _flowIntensity : 'none',
      painLevel: _painLevel,
      mood: _mood,
      energy: _energy,
      sleepQuality: _sleepQuality,
      stressLevel: _stressLevel,
      hydration: _hydration,
      movement: _movement,
      nutrition: _nutrition,
      symptoms: _selectedSymptoms,
      notes: _notesController.text.trim(),
      sleepChanged: _sleepChanged,
      stressIncreased: _stressIncreased,
      routineChanged: _routineChanged,
      foodChanged: _foodChanged,
      exerciseChanged: _exerciseChanged,
      spottingOnly: _spottingOnly,
    );
    await StorageService.saveDailyLog(log);

    final monday = CycleCalculator.getMondayOf(_selectedDate);
    await StorageService.saveWeeklyLog(
      WeeklyLog(
        weekStart: monday,
        sleepPattern: _sleepPattern,
        stressLevel: _weeklyStressLevel,
        hydration: _weeklyHydration,
        foodHabits: _foodHabits,
        movement: _weeklyMovement,
        productivity: _productivity,
      ),
    );

    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text(AppLocalizations.of(context).translate('log_saved')),
          ],
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _deleteSelectedLog() async {
    final date = CycleCalculator.formatDate(_selectedDate);
    await StorageService.deleteDailyLog(date);
    if (!mounted) return;
    _loadDailyLogForDate(_selectedDate);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Log deleted'),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }

  Future<void> _saveMedication() async {
    final name = _medNameController.text.trim();
    final dosage = _medDosageController.text.trim();
    if (name.isEmpty || dosage.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add medication name and dosage'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final date = CycleCalculator.formatDate(_selectedDate);
    final existing = _editingMedication;
    final log = MedicationLog(
      id: existing?.id ?? '$date-${DateTime.now().microsecondsSinceEpoch}',
      date: date,
      name: name,
      dosage: dosage,
      frequency: _medFrequency,
      notes: _medNotesController.text.trim(),
    );
    await StorageService.saveMedicationLog(log);
    if (!mounted) return;
    setState(_clearMedicationForm);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Medication saved'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _editMedication(MedicationLog log) {
    setState(() {
      _editingMedication = log;
      _selectedDate = CycleCalculator.parseDate(log.date);
      _medNameController.text = log.name;
      _medDosageController.text = log.dosage;
      _medFrequency = log.frequency.isEmpty ? 'As needed' : log.frequency;
      _medNotesController.text = log.notes;
    });
  }

  Future<void> _deleteMedication(MedicationLog log) async {
    await StorageService.deleteMedicationLog(log.id);
    if (!mounted) return;
    setState(() {
      if (_editingMedication?.id == log.id) _clearMedicationForm();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Medication removed'),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }

  void _clearMedicationForm() {
    _editingMedication = null;
    _medNameController.clear();
    _medDosageController.clear();
    _medFrequency = 'As needed';
    _medNotesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryPurple,
          unselectedLabelColor: AppTheme.textLight,
          indicatorColor: AppTheme.primaryPurple,
          tabs: [
            Tab(text: l10n.translate('daily_log')),
            Tab(text: l10n.translate('calendar')),
            const Tab(text: 'Medication'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildDailyLogTab(l10n),
              _buildCalendarTab(l10n),
              _buildMedicationTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDailyLogTab(AppLocalizations l10n) {
    final showFollowUp =
        _painLevel >= 3 || _mood == 'exhausted' || _mood == 'sad';
    final hasExistingLog =
        StorageService.getDailyLogForDate(
          CycleCalculator.formatDate(_selectedDate),
        ) !=
        null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildDateHeader(hasExistingLog),
        const SizedBox(height: 16),
        _buildToggle(l10n.translate('period_started'), _periodStarted, (value) {
          setState(() {
            _periodStarted = value;
            if (!value) {
              _periodEnded = false;
              _flowIntensity = 'none';
            }
          });
        }),
        if (_periodStarted) ...[
          const SizedBox(height: 12),
          _buildToggle(
            'Period ended today?',
            _periodEnded,
            (value) => setState(() => _periodEnded = value),
          ),
          const SizedBox(height: 16),
          _buildFlowSelector(l10n),
        ],
        const SizedBox(height: 16),
        _sectionCard([
          _buildPainSelector(l10n),
          const SizedBox(height: 16),
          _buildMoodSelector(l10n),
          const SizedBox(height: 16),
          _buildEnergySelector(l10n),
          const SizedBox(height: 16),
          _buildSymptomsChips(l10n),
        ]),
        const SizedBox(height: 16),
        _buildDailyContextCard(),
        if (showFollowUp) ...[
          const SizedBox(height: 16),
          _buildFollowUpSection(l10n),
        ],
        const SizedBox(height: 16),
        _buildWeeklyCheckin(l10n),
        const SizedBox(height: 16),
        _buildNotesField(l10n),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _saveLog,
                icon: const Icon(Icons.save_outlined),
                label: Text(l10n.translate('save')),
              ),
            ),
            if (hasExistingLog) ...[
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: _deleteSelectedLog,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete'),
              ),
            ],
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildDateHeader(bool hasExistingLog) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.event_note, color: AppTheme.primaryPurple),
        title: Text(
          DateFormat('EEEE, d MMMM yyyy').format(_selectedDate),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          hasExistingLog
              ? 'Editing saved log'
              : 'No log saved for this date yet',
        ),
        trailing: IconButton(
          tooltip: 'Choose date',
          icon: const Icon(Icons.calendar_month),
          onPressed: _pickLogDate,
        ),
      ),
    );
  }

  Widget _sectionCard(List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  Widget _buildToggle(String label, bool value, ValueChanged<bool> onChanged) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: true, label: Text(l10n.translate('yes'))),
                ButtonSegment(value: false, label: Text(l10n.translate('no'))),
              ],
              selected: {value},
              onSelectionChanged: (selection) => onChanged(selection.first),
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: AppTheme.primaryPurple,
                selectedForegroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlowSelector(AppLocalizations l10n) {
    return _chipGroup(
      title: l10n.translate('flow'),
      options: ['light', 'medium', 'heavy'],
      selected: _flowIntensity,
      labelFor: l10n.translate,
      onSelected: (value) => setState(() => _flowIntensity = value),
    );
  }

  Widget _buildPainSelector(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.translate('pain_level'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: List.generate(
            6,
            (i) => ChoiceChip(
              label: Text('$i'),
              selected: _painLevel == i,
              onSelected: (_) => setState(() => _painLevel = i),
              selectedColor: AppTheme.primaryPurple,
              labelStyle: TextStyle(
                color: _painLevel == i ? Colors.white : AppTheme.textDark,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoodSelector(AppLocalizations l10n) {
    return _chipGroup(
      title: l10n.translate('mood'),
      options: ['happy', 'neutral', 'sad', 'anxious', 'exhausted'],
      selected: _mood,
      labelFor: _titleCase,
      onSelected: (value) => setState(() => _mood = value),
    );
  }

  Widget _buildEnergySelector(AppLocalizations l10n) {
    return _chipGroup(
      title: l10n.translate('energy'),
      options: ['low', 'medium', 'high'],
      selected: _energy,
      labelFor: l10n.translate,
      onSelected: (value) => setState(() => _energy = value),
    );
  }

  Widget _buildSymptomsChips(AppLocalizations l10n) {
    final symptoms = [
      'Cramps',
      'Bloating',
      'Headache',
      'Nausea',
      'Back Pain',
      'Spotting',
      'None',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.translate('symptoms'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symptoms.map((symptom) {
            return FilterChip(
              label: Text(symptom),
              selected: _selectedSymptoms.contains(symptom),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    if (symptom == 'None') {
                      _selectedSymptoms = ['None'];
                    } else {
                      _selectedSymptoms.remove('None');
                      if (!_selectedSymptoms.contains(symptom)) {
                        _selectedSymptoms.add(symptom);
                      }
                    }
                  } else {
                    _selectedSymptoms.remove(symptom);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDailyContextCard() {
    return _sectionCard([
      const Text('Body context', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Sleep',
        options: ['poor', 'fair', 'good'],
        selected: _sleepQuality,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _sleepQuality = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Stress',
        options: ['low', 'medium', 'high'],
        selected: _stressLevel,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _stressLevel = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Hydration',
        options: ['low', 'normal', 'good'],
        selected: _hydration,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _hydration = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Movement',
        options: ['none', 'light', 'moderate', 'regular'],
        selected: _movement,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _movement = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Nutrition',
        options: ['irregular', 'regular', 'balanced'],
        selected: _nutrition,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _nutrition = v),
      ),
    ]);
  }

  Widget _chipGroup({
    required String title,
    required List<String> options,
    required String selected,
    required String Function(String) labelFor,
    required ValueChanged<String> onSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selected == option;
            return ChoiceChip(
              label: Text(labelFor(option)),
              selected: isSelected,
              onSelected: (_) => onSelected(option),
              selectedColor: AppTheme.lightPurple,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryPurple : AppTheme.textDark,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFollowUpSection(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.lightPurple.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.translate('follow_up'),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryPurple,
            ),
          ),
          const SizedBox(height: 12),
          _followUpQuestion(
            'Sleep changed?',
            _sleepChanged,
            (v) => setState(() => _sleepChanged = v),
          ),
          _followUpQuestion(
            'Stress increased?',
            _stressIncreased,
            (v) => setState(() => _stressIncreased = v),
          ),
          _followUpQuestion(
            'Routine changed?',
            _routineChanged,
            (v) => setState(() => _routineChanged = v),
          ),
          _followUpQuestion(
            'Food changed?',
            _foodChanged,
            (v) => setState(() => _foodChanged = v),
          ),
          _followUpQuestion(
            'Exercise changed?',
            _exerciseChanged,
            (v) => setState(() => _exerciseChanged = v),
          ),
          _followUpQuestion(
            'Spotting only?',
            _spottingOnly,
            (v) => setState(() => _spottingOnly = v),
          ),
        ],
      ),
    );
  }

  Widget _followUpQuestion(
    String question,
    bool? value,
    ValueChanged<bool?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(child: Text(question, style: const TextStyle(fontSize: 14))),
          IconButton(
            tooltip: 'Yes',
            icon: Icon(
              Icons.check_circle,
              color: value == true ? Colors.green : Colors.grey,
            ),
            onPressed: () => onChanged(value == true ? null : true),
          ),
          IconButton(
            tooltip: 'No',
            icon: Icon(
              Icons.cancel,
              color: value == false ? Colors.red : Colors.grey,
            ),
            onPressed: () => onChanged(value == false ? null : false),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyCheckin(AppLocalizations l10n) {
    return _sectionCard([
      Text(
        l10n.translate('weekly_checkin'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Weekly sleep',
        options: ['poor', 'fair', 'good'],
        selected: _sleepPattern,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _sleepPattern = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Weekly stress',
        options: ['low', 'medium', 'high'],
        selected: _weeklyStressLevel,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _weeklyStressLevel = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Weekly hydration',
        options: ['low', 'normal', 'good'],
        selected: _weeklyHydration,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _weeklyHydration = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Food habits',
        options: ['irregular', 'regular', 'balanced'],
        selected: _foodHabits,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _foodHabits = v),
      ),
      const SizedBox(height: 12),
      _chipGroup(
        title: 'Movement',
        options: ['light', 'regular'],
        selected: _weeklyMovement,
        labelFor: _titleCase,
        onSelected: (v) => setState(() => _weeklyMovement = v),
      ),
    ]);
  }

  Widget _buildNotesField(AppLocalizations l10n) {
    return TextField(
      controller: _notesController,
      maxLines: 3,
      textInputAction: TextInputAction.newline,
      decoration: InputDecoration(
        labelText: l10n.translate('notes'),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildCalendarTab(AppLocalizations l10n) {
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedMonth.year,
      _focusedMonth.month,
    );
    final firstDay =
        DateTime(_focusedMonth.year, _focusedMonth.month, 1).weekday % 7;
    final logs = StorageService.getDailyLogs();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => setState(
                () => _focusedMonth = DateTime(
                  _focusedMonth.year,
                  _focusedMonth.month - 1,
                ),
              ),
            ),
            Text(
              DateFormat('MMMM yyyy').format(_focusedMonth),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () => setState(
                () => _focusedMonth = DateTime(
                  _focusedMonth.year,
                  _focusedMonth.month + 1,
                ),
              ),
            ),
          ],
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 7,
          children: _weekDays
              .map(
                (day) => Center(
                  child: Text(
                    day,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              )
              .toList(),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 42,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
          ),
          itemBuilder: (context, index) {
            final day = index - firstDay + 1;
            if (day <= 0 || day > daysInMonth) return const SizedBox();

            final date = DateTime(_focusedMonth.year, _focusedMonth.month, day);
            final dateStr = CycleCalculator.formatDate(date);
            final log = _findLog(logs, dateStr);
            final isPeriod = log?.periodStarted ?? false;
            final isToday =
                dateStr == CycleCalculator.formatDate(DateTime.now());

            return GestureDetector(
              onTap: () {
                if (log == null) {
                  _loadDailyLogForDate(date);
                  _tabController.animateTo(0);
                } else {
                  _showLogDetails(log);
                }
              },
              child: Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isPeriod
                      ? AppTheme.softPink
                      : (log != null ? AppTheme.lightPurple : Colors.white),
                  border: Border.all(
                    color: isToday
                        ? AppTheme.primaryPurple
                        : Colors.transparent,
                    width: isToday ? 2 : 1,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$day',
                        style: TextStyle(
                          fontWeight: isToday
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      if (log != null)
                        Icon(
                          isPeriod ? Icons.water_drop : Icons.check,
                          size: 10,
                          color: AppTheme.primaryPurple,
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildLegend(),
        const SizedBox(height: 16),
        _buildCycleSupportNote(logs),
      ],
    );
  }

  DailyLog? _findLog(List<DailyLog> logs, String date) {
    for (final log in logs) {
      if (log.date == date) return log;
    }
    return null;
  }

  Widget _buildCycleSupportNote(List<DailyLog> logs) {
    final startsThisMonth = CycleCalculator.countPeriodStartsInMonth(
      logs,
      _focusedMonth,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          startsThisMonth > 1
              ? '$startsThisMonth period starts are logged in this month. Naari Cycle keeps them as separate cycle events.'
              : 'Tap any date to add, edit, or review logs for early, delayed, skipped, or irregular cycles.',
          style: const TextStyle(color: AppTheme.textLight),
        ),
      ),
    );
  }

  void _showLogDetails(DailyLog log) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Log for ${log.date}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _detailLine('Period', log.periodStarted ? 'Yes' : 'No'),
            _detailLine('Pain', '${log.painLevel}/5'),
            _detailLine('Mood', _titleCase(log.mood)),
            _detailLine('Energy', _titleCase(log.energy)),
            _detailLine('Hydration', _titleCase(log.hydration)),
            _detailLine(
              'Symptoms',
              log.symptoms.isEmpty ? 'None' : log.symptoms.join(', '),
            ),
            if (log.notes.isNotEmpty) _detailLine('Notes', log.notes),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      _loadDailyLogForDate(CycleCalculator.parseDate(log.date));
                      _loadWeeklyLog(CycleCalculator.parseDate(log.date));
                      _tabController.animateTo(0);
                    },
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);
                    await StorageService.deleteDailyLog(log.date);
                    if (mounted) setState(() {});
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: const TextStyle(color: AppTheme.textLight),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 8,
      children: [
        _legendItem(AppTheme.softPink, 'Period'),
        _legendItem(AppTheme.lightPurple, 'Logged'),
        _legendItem(Colors.white, 'Empty'),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.lightPurple),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildMedicationTab() {
    final meds = StorageService.getMedicationLogs();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _editingMedication == null
                      ? 'Add medication or supplement'
                      : 'Edit medication',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: _pickLogDate,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Date',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(CycleCalculator.formatDate(_selectedDate)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _medNameController,
                  decoration: InputDecoration(
                    labelText: 'Medication name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _medDosageController,
                  decoration: InputDecoration(
                    labelText: 'Dosage',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _medFrequency,
                  decoration: InputDecoration(
                    labelText: 'Frequency',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items:
                      const [
                            'As needed',
                            'Once daily',
                            'Twice daily',
                            'Weekly',
                            'During period',
                          ]
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                  onChanged: (value) =>
                      setState(() => _medFrequency = value ?? 'As needed'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _medNotesController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'Notes',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _saveMedication,
                        icon: const Icon(Icons.medication_outlined),
                        label: const Text('Save medication'),
                      ),
                    ),
                    if (_editingMedication != null) ...[
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () => setState(_clearMedicationForm),
                        child: const Text('Cancel'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Medication history',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (meds.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'No medication logs yet. Add cycle-related medication or supplements here.',
              ),
            ),
          )
        else
          ...meds.map(
            (log) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppTheme.lightPurple,
                  child: Icon(Icons.medication, color: AppTheme.primaryPurple),
                ),
                title: Text(
                  log.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${log.date} - ${log.dosage} - ${log.frequency}${log.notes.isEmpty ? '' : '\n${log.notes}'}',
                ),
                isThreeLine: log.notes.isNotEmpty,
                trailing: Wrap(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _editMedication(log),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _deleteMedication(log),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1).replaceAll('_', ' ');
  }
}
