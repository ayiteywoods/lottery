enum TicketStatus { active, won, lost, expired }

class Ticket {
  const Ticket({
    required this.id,
    required this.ticketNumber,
    required this.gameId,
    required this.gameName,
    required this.numbers,
    required this.stakeAmount,
    required this.potentialWinnings,
    required this.drawDate,
    required this.purchasedAt,
    required this.status,
    this.winAmount,
  });

  final String id;
  final String ticketNumber;
  final String gameId;
  final String gameName;
  final List<int> numbers;
  final double stakeAmount;
  final double potentialWinnings;
  final DateTime drawDate;
  final DateTime purchasedAt;
  final TicketStatus status;
  final double? winAmount;

  String get statusLabel => switch (status) {
        TicketStatus.active => 'Active',
        TicketStatus.won => 'Won',
        TicketStatus.lost => 'Not Won',
        TicketStatus.expired => 'Expired',
      };
}
