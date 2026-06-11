import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/utils/formatters.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      MockData.userName[0],
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          MockData.userName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(MockData.userEmail, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        Text(MockData.userPhone, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined, color: AppColors.warning),
                  title: const Text('KYC Verification'),
                  subtitle: const Text('Pending review', style: TextStyle(color: AppColors.warning)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.kyc),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.account_balance_wallet_outlined, color: AppColors.gold),
                  title: const Text('Wallet Balance'),
                  trailing: Text(
                    Formatters.currency(MockData.walletBalance),
                    style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _MenuSection(
            title: 'Account',
            items: [
              _MenuItem(icon: Icons.person_outline, label: 'Edit Profile', onTap: () {}),
              _MenuItem(icon: Icons.settings_outlined, label: 'Settings', onTap: () => context.push(AppRoutes.settings)),
              _MenuItem(icon: Icons.history, label: 'Transaction History', onTap: () => context.go('/home/wallet')),
              _MenuItem(icon: Icons.emoji_events_outlined, label: 'Winning History', onTap: () => context.go('/home/tickets')),
            ],
          ),
          const SizedBox(height: 12),
          _MenuSection(
            title: 'Support & Safety',
            items: [
              _MenuItem(icon: Icons.help_outline, label: 'Help & Support', onTap: () => context.push(AppRoutes.support)),
              _MenuItem(icon: Icons.shield_outlined, label: 'Responsible Gaming', onTap: () {}),
              _MenuItem(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy', onTap: () {}),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => context.go(AppRoutes.login),
            icon: const Icon(Icons.logout, color: AppColors.error),
            label: const Text('Sign Out', style: TextStyle(color: AppColors.error)),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  const _MenuSection({required this.title, required this.items});

  final String title;
  final List<_MenuItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(title, style: const TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ),
        Card(
          child: Column(
            children: items
                .map((item) => ListTile(
                      leading: Icon(item.icon, color: AppColors.textSecondary),
                      title: Text(item.label),
                      trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
                      onTap: item.onTap,
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _MenuItem {
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}
