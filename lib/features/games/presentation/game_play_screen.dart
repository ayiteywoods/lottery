import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/lottery_game.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/lotto_ball.dart';
import '../../../shared/widgets/primary_button.dart';

class GamePlayScreen extends StatefulWidget {
  const GamePlayScreen({super.key, required this.gameId});

  final String gameId;

  @override
  State<GamePlayScreen> createState() => _GamePlayScreenState();
}

class _GamePlayScreenState extends State<GamePlayScreen> {
  final _selected = <int>{};
  double _stake = 5;
  bool _purchasing = false;

  LotteryGame? get _game => MockData.gameById(widget.gameId);

  void _toggleNumber(int number) {
    final game = _game;
    if (game == null) return;
    setState(() {
      if (_selected.contains(number)) {
        _selected.remove(number);
      } else if (_selected.length < game.pickCount) {
        _selected.add(number);
      }
    });
  }

  void _quickPick() {
    final game = _game;
    if (game == null) return;
    final random = Random();
    final numbers = <int>{};
    while (numbers.length < game.pickCount) {
      numbers.add(random.nextInt(game.numberMax) + 1);
    }
    setState(() => _selected
      ..clear()
      ..addAll(numbers));
  }

  void _clear() => setState(_selected.clear);

  Future<void> _confirmPurchase() async {
    final game = _game;
    if (game == null) return;
    if (_selected.length != game.pickCount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select ${game.pickCount} numbers')),
      );
      return;
    }

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _PurchaseSheet(
        game: game,
        numbers: _selected.toList()..sort(),
        stake: _stake,
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _purchasing = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _purchasing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ticket purchased successfully! 🎉')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    if (game == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Game not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(game.name),
        actions: [
          TextButton(onPressed: _quickPick, child: const Text('Quick Pick')),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: AppColors.heroGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Jackpot ${Formatters.currency(game.jackpotAmount)}',
                          style: const TextStyle(color: AppColors.goldLight, fontWeight: FontWeight.w800, fontSize: 20),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pick ${game.pickCount} numbers (1–${game.numberMax})',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Selected (${_selected.length}/${game.pickCount})',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      if (_selected.isNotEmpty)
                        TextButton(onPressed: _clear, child: const Text('Clear')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_selected.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      children: (_selected.toList()..sort())
                          .map((n) => LottoBall(number: n, size: 40, selected: true))
                          .toList(),
                    )
                  else
                    const Text('Tap numbers below or use Quick Pick', style: TextStyle(color: AppColors.textMuted)),
                  const SizedBox(height: 20),
                  Text('Choose Numbers', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      game.numberMax,
                      (i) {
                        final number = i + 1;
                        return LottoBall(
                          number: number,
                          size: 42,
                          selected: _selected.contains(number),
                          onTap: () => _toggleNumber(number),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Stake Amount', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Slider(
                    value: _stake,
                    min: game.minStake,
                    max: game.maxStake,
                    divisions: ((game.maxStake - game.minStake) / (game.minStake)).round(),
                    activeColor: AppColors.gold,
                    label: Formatters.currency(_stake),
                    onChanged: (v) => setState(() => _stake = v),
                  ),
                  Center(
                    child: Text(
                      Formatters.currency(_stake),
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.gold,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              child: PrimaryButton(
                label: 'Confirm Purchase — ${Formatters.currency(_stake)}',
                loading: _purchasing,
                onPressed: _confirmPurchase,
                icon: Icons.shopping_cart_outlined,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PurchaseSheet extends StatelessWidget {
  const _PurchaseSheet({
    required this.game,
    required this.numbers,
    required this.stake,
  });

  final LotteryGame game;
  final List<int> numbers;
  final double stake;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Confirm Ticket', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          _Row(label: 'Game', value: game.name),
          _Row(label: 'Numbers', value: numbers.map((n) => n.toString().padLeft(2, '0')).join(' - ')),
          _Row(label: 'Draw', value: Formatters.dateTime(game.nextDrawAt)),
          _Row(label: 'Stake', value: Formatters.currency(stake)),
          _Row(label: 'Wallet', value: Formatters.currency(MockData.walletBalance)),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Buy Ticket'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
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
