import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/ticket.dart';
import '../models/transaction.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.color});

  factory StatusChip.ticket(TicketStatus status) {
    final (label, color) = switch (status) {
      TicketStatus.active => ('Active', AppColors.primary),
      TicketStatus.won => ('Won', AppColors.success),
      TicketStatus.lost => ('Not Won', AppColors.textMuted),
      TicketStatus.expired => ('Expired', AppColors.warning),
    };
    return StatusChip(label: label, color: color);
  }

  factory StatusChip.transaction(TransactionStatus status) {
    final (label, color) = switch (status) {
      TransactionStatus.completed => ('Completed', AppColors.success),
      TransactionStatus.pending => ('Pending', AppColors.warning),
      TransactionStatus.failed => ('Failed', AppColors.error),
    };
    return StatusChip(label: label, color: color);
  }

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
