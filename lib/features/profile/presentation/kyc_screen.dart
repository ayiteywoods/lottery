import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/primary_button.dart';

class KycScreen extends StatelessWidget {
  const KycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KYC Verification')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.warning),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Verify your identity to unlock withdrawals and higher limits.',
                      style: TextStyle(color: AppColors.warning, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Upload Documents', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            const SizedBox(height: 16),
            const _UploadTile(
              icon: Icons.badge_outlined,
              title: 'National ID Card',
              subtitle: 'Front and back',
              required: true,
            ),
            const _UploadTile(
              icon: Icons.face_outlined,
              title: 'Passport Photograph',
              subtitle: 'Clear face photo',
              required: true,
            ),
            const _UploadTile(
              icon: Icons.home_outlined,
              title: 'Proof of Address',
              subtitle: 'Utility bill or bank statement',
              required: false,
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Submit for Review',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Documents submitted — status: Pending')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _UploadTile extends StatelessWidget {
  const _UploadTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.required,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.surfaceLight,
          child: Icon(icon, color: AppColors.gold),
        ),
        title: Row(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            if (required) ...[
              const SizedBox(width: 6),
              const Text('*', style: TextStyle(color: AppColors.error)),
            ],
          ],
        ),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: OutlinedButton(
          onPressed: () {},
          child: const Text('Upload'),
        ),
      ),
    );
  }
}
