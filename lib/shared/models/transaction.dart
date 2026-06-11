enum TransactionType { deposit, withdrawal, ticketPurchase, winning, bonus }

enum TransactionStatus { completed, pending, failed }

class WalletTransaction {
  const WalletTransaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.reference,
    required this.status,
    required this.createdAt,
    required this.description,
  });

  final String id;
  final TransactionType type;
  final double amount;
  final String reference;
  final TransactionStatus status;
  final DateTime createdAt;
  final String description;

  String get typeLabel => switch (type) {
        TransactionType.deposit => 'Deposit',
        TransactionType.withdrawal => 'Withdrawal',
        TransactionType.ticketPurchase => 'Ticket Purchase',
        TransactionType.winning => 'Winning',
        TransactionType.bonus => 'Bonus',
      };

  bool get isCredit =>
      type == TransactionType.deposit ||
      type == TransactionType.winning ||
      type == TransactionType.bonus;
}
