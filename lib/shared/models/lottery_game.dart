enum GameType { daily, weekly, jackpot, promotional }

class LotteryGame {
  const LotteryGame({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.pickCount,
    required this.numberMax,
    required this.minStake,
    required this.maxStake,
    required this.jackpotAmount,
    required this.nextDrawAt,
    required this.closesAt,
    required this.iconEmoji,
  });

  final String id;
  final String name;
  final GameType type;
  final String description;
  final int pickCount;
  final int numberMax;
  final double minStake;
  final double maxStake;
  final double jackpotAmount;
  final DateTime nextDrawAt;
  final DateTime closesAt;
  final String iconEmoji;

  String get typeLabel => switch (type) {
        GameType.daily => 'Daily Draw',
        GameType.weekly => 'Weekly Draw',
        GameType.jackpot => 'Jackpot',
        GameType.promotional => 'Promo',
      };
}
