import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _drawReminders = true;
  bool _promotions = false;
  bool _biometrics = true;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _SectionHeader('Notifications'),
          SwitchListTile(
            title: const Text('Push Notifications'),
            value: _pushNotifications,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _pushNotifications = v),
          ),
          SwitchListTile(
            title: const Text('Draw Reminders'),
            value: _drawReminders,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _drawReminders = v),
          ),
          SwitchListTile(
            title: const Text('Promotions & Offers'),
            value: _promotions,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _promotions = v),
          ),
          const Divider(),
          const _SectionHeader('Security'),
          SwitchListTile(
            title: const Text('Biometric Login'),
            subtitle: const Text('Fingerprint / Face ID'),
            value: _biometrics,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _biometrics = v),
          ),
          ListTile(
            title: const Text('Change Password'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(),
          const _SectionHeader('Preferences'),
          ListTile(
            title: const Text('Language'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_language, style: const TextStyle(color: AppColors.textSecondary)),
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: () {},
          ),
          const Divider(),
          const _SectionHeader('Responsible Gaming'),
          ListTile(
            title: const Text('Daily Spending Limit'),
            subtitle: const Text('GHS 100 / day'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Self-Exclusion'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 13),
      ),
    );
  }
}
