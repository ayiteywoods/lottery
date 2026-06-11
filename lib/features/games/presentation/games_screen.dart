import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/lottery_game.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/countdown_timer.dart';
import '../../../shared/widgets/gradient_card.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Play Lottery')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.games.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final game = MockData.games[index];
          return _GameCard(game: game);
        },
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({required this.game});

  final LotteryGame game;

  Color get _typeColor => switch (game.type) {
        GameType.daily => AppColors.primary,
        GameType.weekly => AppColors.gold,
        GameType.jackpot => AppColors.accent,
        GameType.promotional => AppColors.warning,
      };

  @override
  Widget build(BuildContext context) {
    return GradientCard(
      onTap: () => context.push('/home/games/play/${game.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(game.iconEmoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          game.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: _typeColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            game.typeLabel,
                            style: TextStyle(color: _typeColor, fontSize: 10, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      game.description,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Jackpot', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                  Text(
                    Formatters.currency(game.jackpotAmount),
                    style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w800, fontSize: 18),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Closes', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                  Text(Formatters.time(game.closesAt), style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          CountdownTimer(target: game.nextDrawAt),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => context.push('/home/games/play/${game.id}'),
              child: Text('Pick Numbers — ${game.pickCount} from ${game.numberMax}'),
            ),
          ),
        ],
      ),
    );
  }
}
