import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/transaction.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/gradient_card.dart';
import '../../../shared/widgets/status_chip.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GradientCard(
            gradient: AppColors.goldGradient,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Available Balance',
                  style: TextStyle(color: AppColors.background.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: 4),
                Text(
                  Formatters.currency(MockData.walletBalance),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.background,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bonus: ${Formatters.currency(MockData.bonusBalance)}',
                  style: TextStyle(color: AppColors.background.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => context.push('/home/wallet/deposit'),
                  icon: const Icon(Icons.add),
                  label: const Text('Deposit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/home/wallet/withdraw'),
                  icon: const Icon(Icons.arrow_upward),
                  label: const Text('Withdraw'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Transactions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...MockData.transactions.map((tx) => _TransactionTile(transaction: tx)),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final WalletTransaction transaction;

  IconData get _icon => switch (transaction.type) {
        TransactionType.deposit => Icons.arrow_downward,
        TransactionType.withdrawal => Icons.arrow_upward,
        TransactionType.ticketPurchase => Icons.confirmation_number_outlined,
        TransactionType.winning => Icons.emoji_events_outlined,
        TransactionType.bonus => Icons.card_giftcard,
      };

  @override
  Widget build(BuildContext context) {
    final prefix = transaction.isCredit ? '+' : '-';
    final color = transaction.isCredit ? AppColors.success : AppColors.textPrimary;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.surfaceLight,
          child: Icon(_icon, color: AppColors.gold, size: 20),
        ),
        title: Text(transaction.typeLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(
          '${Formatters.dateTime(transaction.createdAt)} · ${transaction.reference}',
          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$prefix${Formatters.currency(transaction.amount)}',
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
            ),
            StatusChip.transaction(transaction.status),
          ],
        ),
      ),
    );
  }
}
