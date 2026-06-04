import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../utils/cycle_calculator.dart';
import '../localization/app_localizations.dart';
import '../main.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Page 1 data
  String _selectedLang = 'en';
  final List<Map<String, String>> _langs = [
    {'code': 'en', 'name': 'English', 'native': 'English'},
    {'code': 'hi', 'name': 'Hindi', 'native': 'हिन्दी'},
    {'code': 'ml', 'name': 'Malayalam', 'native': 'മലയാളം'},
    {'code': 'kn', 'name': 'Kannada', 'native': 'ಕನ್ನಡ'},
  ];

  // Page 2 data
  final TextEditingController _nameController = TextEditingController();

  // Page 3 data
  DateTime _lastPeriodDate = DateTime.now();
  int _cycleLength = 28;

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    await StorageService.saveUserName(_nameController.text);
    await StorageService.saveLanguageCode(_selectedLang);
    await StorageService.saveLastPeriodDate(
      CycleCalculator.formatDate(_lastPeriodDate),
    );
    await StorageService.saveCycleLength(_cycleLength);
    await StorageService.setOnboarded(true);

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => _buildProgressDot(index)),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) => setState(() => _currentPage = page),
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildLanguagePage(l10n),
                  _buildNamePage(l10n),
                  _buildSetupPage(l10n),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _currentPage == 1 && _nameController.text.isEmpty
                      ? null
                      : _nextPage,
                  child: Text(
                    _currentPage == 2
                        ? l10n.translate('get_started')
                        : l10n.translate('next'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressDot(int index) {
    return Container(
      height: 8,
      width: _currentPage == index ? 24 : 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: _currentPage == index
            ? AppTheme.primaryPurple
            : AppTheme.lightPurple,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildLanguagePage(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ClipOval(
              child: Image.asset(
                'assets/images/logo.jpeg',
                width: 80,
                height: 80,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.favorite,
                  color: AppTheme.primaryPurple,
                  size: 60,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            l10n.translate('language_select'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: _langs.length,
              itemBuilder: (context, index) {
                final lang = _langs[index];
                final isSelected = _selectedLang == lang['code'];
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedLang = lang['code']!);
                    // Trigger app-wide locale change immediately if possible,
                    // or just update local state and wait for finish.
                    // For now, let's update the app state.
                    NaariCycleApp.of(context).setLocale(Locale(lang['code']!));
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryPurple : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.primaryPurple),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lang['name']!,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? Colors.white
                                    : AppTheme.textDark,
                              ),
                            ),
                            Text(
                              lang['name']!,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white70
                                    : AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                        Icon(
                          isSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: isSelected
                              ? Colors.white
                              : AppTheme.primaryPurple,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNamePage(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Icon(
              Icons.person_outline,
              size: 100,
              color: AppTheme.primaryPurple,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            l10n.translate('name_entry'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: l10n.translate('name_hint'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            onChanged: (val) => setState(() {}),
          ),
        ],
      ),
    );
  }

  Widget _buildSetupPage(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.translate('period_setup'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 32),
          Text(
            l10n.translate('last_period_date'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: _lastPeriodDate,
                firstDate: DateTime.now().subtract(const Duration(days: 90)),
                lastDate: DateTime.now(),
                builder: (context, child) => Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: AppTheme.primaryPurple,
                    ),
                  ),
                  child: child!,
                ),
              );
              if (date != null) setState(() => _lastPeriodDate = date);
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.primaryPurple),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    color: AppTheme.primaryPurple,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    CycleCalculator.formatDate(_lastPeriodDate),
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            l10n.translate('cycle_length'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: _cycleLength > 20
                    ? () => setState(() => _cycleLength--)
                    : null,
                icon: const Icon(
                  Icons.remove_circle_outline,
                  size: 32,
                  color: AppTheme.primaryPurple,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_cycleLength ${l10n.translate('days')}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: _cycleLength < 45
                    ? () => setState(() => _cycleLength++)
                    : null,
                icon: const Icon(
                  Icons.add_circle_outline,
                  size: 32,
                  color: AppTheme.primaryPurple,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
