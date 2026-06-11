import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/primary_button.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  String _method = 'momo';
  final _amountController = TextEditingController(text: '50');
  bool _loading = false;

  static const _methods = [
    ('momo', 'Mobile Money', Icons.phone_android),
    ('card', 'Debit/Credit Card', Icons.credit_card),
    ('bank', 'Bank Transfer', Icons.account_balance),
  ];

  Future<void> _deposit() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Deposit initiated successfully')),
    );
    context.pop();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deposit Funds')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Payment Method', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ..._methods.map((m) {
              final selected = _method == m.$1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
                  ),
                  tileColor: selected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.surfaceLight,
                  leading: Icon(m.$3, color: selected ? AppColors.primary : AppColors.textSecondary),
                  title: Text(m.$2),
                  trailing: selected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                  onTap: () => setState(() => _method = m.$1),
                ),
              );
            }),
            const SizedBox(height: 24),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount (GHS)',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
            ),
            const Spacer(),
            PrimaryButton(label: 'Deposit', loading: _loading, onPressed: _deposit),
          ],
        ),
      ),
    );
  }
}
