import '../models/draw_result.dart';
import '../models/lottery_game.dart';
import '../models/promotion.dart';
import '../models/ticket.dart';
import '../models/transaction.dart';

abstract final class MockData {
  static const String userName = 'Kwame Asante';
  static const String userEmail = 'kwame.asante@email.com';
  static const String userPhone = '+233 24 123 4567';
  static const double walletBalance = 245.50;
  static const double bonusBalance = 15.00;

  static final List<LotteryGame> games = [
    LotteryGame(
      id: 'daily-5-90',
      name: 'Daily 5/90',
      type: GameType.daily,
      description: 'Pick 5 numbers from 1–90. Draws every day at 8 PM.',
      pickCount: 5,
      numberMax: 90,
      minStake: 2,
      maxStake: 50,
      jackpotAmount: 50000,
      nextDrawAt: DateTime.now().add(const Duration(hours: 6)),
      closesAt: DateTime.now().add(const Duration(hours: 5, minutes: 30)),
      iconEmoji: '🎯',
    ),
    LotteryGame(
      id: 'weekly-6-49',
      name: 'Weekly 6/49',
      type: GameType.weekly,
      description: 'Pick 6 numbers from 1–49. Draws every Saturday.',
      pickCount: 6,
      numberMax: 49,
      minStake: 5,
      maxStake: 100,
      jackpotAmount: 250000,
      nextDrawAt: DateTime.now().add(const Duration(days: 2)),
      closesAt: DateTime.now().add(const Duration(days: 2, hours: -1)),
      iconEmoji: '⭐',
    ),
    LotteryGame(
      id: 'mega-jackpot',
      name: 'Mega Jackpot',
      type: GameType.jackpot,
      description: 'Life-changing prizes. Match all numbers to win!',
      pickCount: 6,
      numberMax: 49,
      minStake: 10,
      maxStake: 200,
      jackpotAmount: 1500000,
      nextDrawAt: DateTime.now().add(const Duration(days: 5)),
      closesAt: DateTime.now().add(const Duration(days: 5, hours: -2)),
      iconEmoji: '💰',
    ),
    LotteryGame(
      id: 'lucky-friday',
      name: 'Lucky Friday',
      type: GameType.promotional,
      description: 'Special Friday promo — double your stake back!',
      pickCount: 4,
      numberMax: 30,
      minStake: 1,
      maxStake: 20,
      jackpotAmount: 10000,
      nextDrawAt: DateTime.now().add(const Duration(days: 1)),
      closesAt: DateTime.now().add(const Duration(days: 1, hours: -3)),
      iconEmoji: '🎉',
    ),
  ];

  static final List<Ticket> tickets = [
    Ticket(
      id: 't1',
      ticketNumber: 'LT-2026-00847',
      gameId: 'daily-5-90',
      gameName: 'Daily 5/90',
      numbers: [7, 14, 23, 56, 88],
      stakeAmount: 5,
      potentialWinnings: 25000,
      drawDate: DateTime.now().add(const Duration(hours: 6)),
      purchasedAt: DateTime.now().subtract(const Duration(hours: 2)),
      status: TicketStatus.active,
    ),
    Ticket(
      id: 't2',
      ticketNumber: 'LT-2026-00812',
      gameId: 'weekly-6-49',
      gameName: 'Weekly 6/49',
      numbers: [3, 12, 19, 27, 34, 41],
      stakeAmount: 10,
      potentialWinnings: 125000,
      drawDate: DateTime.now().subtract(const Duration(days: 1)),
      purchasedAt: DateTime.now().subtract(const Duration(days: 3)),
      status: TicketStatus.won,
      winAmount: 500,
    ),
    Ticket(
      id: 't3',
      ticketNumber: 'LT-2026-00765',
      gameId: 'daily-5-90',
      gameName: 'Daily 5/90',
      numbers: [2, 18, 33, 45, 67],
      stakeAmount: 2,
      potentialWinnings: 10000,
      drawDate: DateTime.now().subtract(const Duration(days: 2)),
      purchasedAt: DateTime.now().subtract(const Duration(days: 4)),
      status: TicketStatus.lost,
    ),
  ];

  static final List<DrawResult> results = [
    DrawResult(
      id: 'r1',
      gameId: 'daily-5-90',
      gameName: 'Daily 5/90',
      winningNumbers: [11, 24, 38, 52, 79],
      bonusNumber: null,
      drawDate: DateTime.now().subtract(const Duration(days: 1)),
      jackpotAmount: 48000,
      winnersCount: 3,
    ),
    DrawResult(
      id: 'r2',
      gameId: 'weekly-6-49',
      gameName: 'Weekly 6/49',
      winningNumbers: [5, 16, 22, 31, 40, 47],
      bonusNumber: 12,
      drawDate: DateTime.now().subtract(const Duration(days: 7)),
      jackpotAmount: 230000,
      winnersCount: 1,
    ),
    DrawResult(
      id: 'r3',
      gameId: 'daily-5-90',
      gameName: 'Daily 5/90',
      winningNumbers: [3, 19, 44, 61, 85],
      bonusNumber: null,
      drawDate: DateTime.now().subtract(const Duration(days: 2)),
      jackpotAmount: 52000,
      winnersCount: 0,
    ),
  ];

  static final List<WalletTransaction> transactions = [
    WalletTransaction(
      id: 'tx1',
      type: TransactionType.deposit,
      amount: 100,
      reference: 'DEP-88421',
      status: TransactionStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      description: 'Mobile Money deposit',
    ),
    WalletTransaction(
      id: 'tx2',
      type: TransactionType.ticketPurchase,
      amount: 5,
      reference: 'TKT-00847',
      status: TransactionStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      description: 'Daily 5/90 ticket',
    ),
    WalletTransaction(
      id: 'tx3',
      type: TransactionType.winning,
      amount: 500,
      reference: 'WIN-00812',
      status: TransactionStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      description: 'Weekly 6/49 prize',
    ),
    WalletTransaction(
      id: 'tx4',
      type: TransactionType.bonus,
      amount: 15,
      reference: 'BNS-WELCOME',
      status: TransactionStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      description: 'Welcome bonus',
    ),
    WalletTransaction(
      id: 'tx5',
      type: TransactionType.withdrawal,
      amount: 200,
      reference: 'WDR-44210',
      status: TransactionStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      description: 'Bank transfer withdrawal',
    ),
  ];

  static final List<Promotion> promotions = [
    Promotion(
      id: 'p1',
      title: 'Welcome Bonus',
      description: 'Get GHS 15 free when you make your first deposit!',
      badge: 'NEW',
      expiresAt: DateTime.now().add(const Duration(days: 30)),
    ),
    Promotion(
      id: 'p2',
      title: 'Refer & Earn',
      description: 'Invite friends and earn GHS 10 per referral.',
      badge: 'HOT',
      expiresAt: DateTime.now().add(const Duration(days: 60)),
    ),
  ];

  static LotteryGame? gameById(String id) {
    for (final game in games) {
      if (game.id == id) return game;
    }
    return null;
  }

  static Ticket? ticketById(String id) {
    for (final ticket in tickets) {
      if (ticket.id == id) return ticket;
    }
    return null;
  }
}
