import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/ticket.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/countdown_timer.dart';
import '../../../shared/widgets/gradient_card.dart';
import '../../../shared/widgets/lotto_ball.dart';
import '../../../shared/widgets/section_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featuredGame = MockData.games.first;
    final latestResult = MockData.results.first;
    final activeTickets = MockData.tickets.where((t) => t.status == TicketStatus.active).length;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 120,
          floating: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            title: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${MockData.userName.split(' ').first} 👋',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              GradientCard(
                gradient: AppColors.goldGradient,
                padding: const EdgeInsets.all(20),
                onTap: () => context.go('/home/wallet'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wallet Balance',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.background.withValues(alpha: 0.7),
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      Formatters.currency(MockData.walletBalance),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.background,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _QuickStat(
                          label: 'Bonus',
                          value: Formatters.currency(MockData.bonusBalance),
                        ),
                        const SizedBox(width: 24),
                        _QuickStat(
                          label: 'Active Tickets',
                          value: '$activeTickets',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              GradientCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(featuredGame.iconEmoji, style: const TextStyle(fontSize: 32)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                featuredGame.name,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                'Jackpot ${Formatters.currency(featuredGame.jackpotAmount)}',
                                style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Next Draw In', style: TextStyle(color: AppColors.textSecondary)),
                    const SizedBox(height: 8),
                    CountdownTimer(target: featuredGame.nextDrawAt),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.push('/home/games/play/${featuredGame.id}'),
                        child: const Text('Play Now'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Latest Results',
                actionLabel: 'See All',
                onAction: () => context.go('/home/results'),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        latestResult.gameName,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        Formatters.date(latestResult.drawDate),
                        style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: latestResult.winningNumbers
                            .map((n) => LottoBall(number: n, size: 40, winning: true))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(title: 'Promotions'),
              const SizedBox(height: 12),
              ...MockData.promotions.map((promo) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.gold.withValues(alpha: 0.2),
                          child: Text(promo.badge, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.gold)),
                        ),
                        title: Text(promo.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(promo.description, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
                      ),
                    ),
                  )),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ],
    );
  }
}

class _QuickStat extends StatelessWidget {
  const _QuickStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: AppColors.background.withValues(alpha: 0.6), fontSize: 12)),
        Text(value, style: TextStyle(color: AppColors.background, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
