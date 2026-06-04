import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';
import '../utils/app_theme.dart';
import 'home_screen.dart';
import 'tracker_screen.dart';
import 'insights_screen.dart';
import 'penny_screen.dart';
import 'care_screen.dart';
import '../services/storage_service.dart';
import '../main.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [
    HomeScreen(),
    TrackerScreen(),
    InsightsScreen(),
    PennyScreen(),
    CareScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.translate('app_name')),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _showSettings(context, l10n),
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryPurple,
        unselectedItemColor: AppTheme.textLight,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: l10n.translate('home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.track_changes),
            label: l10n.translate('tracker'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bar_chart),
            label: l10n.translate('insights'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            label: l10n.translate('penny'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_border),
            label: l10n.translate('care'),
          ),
        ],
      ),
    );
  }

  void _showSettings(BuildContext context, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.translate('language_select'),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildLangOption(context, 'en', 'English'),
              _buildLangOption(context, 'hi', 'Hindi'),
              _buildLangOption(context, 'ml', 'Malayalam'),
              _buildLangOption(context, 'kn', 'Kannada'),
              const Divider(height: 28),
              _settingsLink(
                context,
                icon: Icons.menu_book_outlined,
                title: 'Learn',
                subtitle: 'Awareness guides and myth vs fact cards',
                route: '/learn',
              ),
              _settingsLink(
                context,
                icon: Icons.verified_user_outlined,
                title: 'Privacy & Trust',
                subtitle: 'Export, explain, or delete saved data',
                route: '/privacy',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLangOption(BuildContext context, String code, String name) {
    final isSelected = StorageService.getLanguageCode() == code;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(name),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppTheme.primaryPurple)
          : null,
      onTap: () async {
        await StorageService.saveLanguageCode(code);
        if (!context.mounted) return;
        NaariCycleApp.of(context).setLocale(Locale(code));
        Navigator.pop(context);
      },
    );
  }

  Widget _settingsLink(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppTheme.primaryPurple),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }
}
