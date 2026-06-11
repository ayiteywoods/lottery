class DrawResult {
  const DrawResult({
    required this.id,
    required this.gameId,
    required this.gameName,
    required this.winningNumbers,
    required this.bonusNumber,
    required this.drawDate,
    required this.jackpotAmount,
    required this.winnersCount,
  });

  final String id;
  final String gameId;
  final String gameName;
  final List<int> winningNumbers;
  final int? bonusNumber;
  final DateTime drawDate;
  final double jackpotAmount;
  final int winnersCount;
}
