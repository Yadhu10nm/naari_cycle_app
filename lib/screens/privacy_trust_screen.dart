import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';

class PrivacyTrustScreen extends StatelessWidget {
  const PrivacyTrustScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Trust')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _header(),
          const SizedBox(height: 16),
          _section(
            icon: Icons.dataset_outlined,
            title: 'What Naari Cycle stores',
            items: const [
              'Profile name and selected language',
              'Cycle setup and saved cycle length',
              'Daily logs: flow, pain, mood, energy, symptoms, notes, lifestyle context',
              'Weekly wellness check-ins',
              'Medication or supplement history you choose to add',
            ],
          ),
          _section(
            icon: Icons.psychology_alt_outlined,
            title: 'Why it is used',
            items: const [
              'To personalize dashboard snapshots and Penny responses',
              'To identify lifestyle and cycle patterns over time',
              'To build care summaries you can copy for appointments',
              'To keep Learn and Insights supportive instead of generic',
            ],
          ),
          _section(
            icon: Icons.lock_outline,
            title: 'Your control',
            items: const [
              'Data stays in this app storage on your device in this MVP.',
              'You can export a readable copy at any time.',
              'You can delete all saved app data from this screen.',
              'Naari Cycle is for awareness and support, not diagnosis.',
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => _copyExport(context),
            icon: const Icon(Icons.copy),
            label: const Text('Copy data export'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _confirmDelete(context),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete all app data'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
          ),
          const SizedBox(height: 24),
          const Text(
            'Trust note: Avoid entering emergency information. For urgent symptoms or safety concerns, seek local medical help.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppTheme.textLight),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.lightPurple),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: AppTheme.primaryPurple,
            size: 36,
          ),
          SizedBox(height: 12),
          Text(
            'Built for clarity and control',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            'Naari Cycle uses your logs to personalize wellness insights. You stay in control of what you save and keep.',
          ),
        ],
      ),
    );
  }

  Widget _section({
    required IconData icon,
    required String title,
    required List<String> items,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.primaryPurple),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 7,
                      color: AppTheme.softPurple,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copyExport(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: StorageService.exportData()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data export copied'),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete all app data?'),
        content: const Text(
          'This clears profile, cycle logs, weekly logs, medication history, and settings saved by Naari Cycle on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;
    await StorageService.clearAll();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/onboarding', (_) => false);
  }
}
