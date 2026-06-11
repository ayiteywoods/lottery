import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/ticket.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/lotto_ball.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/status_chip.dart';

class TicketDetailScreen extends StatelessWidget {
  const TicketDetailScreen({super.key, required this.ticketId});

  final String ticketId;

  @override
  Widget build(BuildContext context) {
    final ticket = MockData.ticketById(ticketId);
    if (ticket == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Ticket not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Share link copied!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    StatusChip.ticket(ticket.status),
                    const SizedBox(height: 12),
                    Text(
                      ticket.ticketNumber,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(ticket.gameName, style: const TextStyle(color: AppColors.textSecondary)),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: ticket.numbers
                          .map((n) => LottoBall(
                                number: n,
                                size: 48,
                                winning: ticket.status == TicketStatus.won,
                                selected: ticket.status == TicketStatus.active,
                              ))
                          .toList(),
                    ),
                    if (ticket.winAmount != null) ...[
                      const SizedBox(height: 20),
                      Text(
                        'You won ${Formatters.currency(ticket.winAmount!)}!',
                        style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w800, fontSize: 18),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _DetailRow(label: 'Draw Date', value: Formatters.dateTime(ticket.drawDate)),
            _DetailRow(label: 'Purchased', value: Formatters.dateTime(ticket.purchasedAt)),
            _DetailRow(label: 'Stake', value: Formatters.currency(ticket.stakeAmount)),
            _DetailRow(label: 'Potential Win', value: Formatters.currency(ticket.potentialWinnings)),
            _DetailRow(label: 'Status', value: ticket.statusLabel),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Copy Ticket Number',
              icon: Icons.copy,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: ticket.ticketNumber));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ticket number copied')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
