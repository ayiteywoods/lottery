import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/data/mock_data.dart';
import '../../../shared/models/draw_result.dart';
import '../../../shared/utils/formatters.dart';
import '../../../shared/widgets/lotto_ball.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  String _searchQuery = '';

  List<DrawResult> get _filtered {
    if (_searchQuery.isEmpty) return MockData.results;
    return MockData.results
        .where((r) => r.gameName.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Draw Results')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search by game name...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final result = _filtered[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                result.gameName,
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                              ),
                            ),
                            Text(
                              Formatters.date(result.drawDate),
                              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ...result.winningNumbers.map((n) => LottoBall(number: n, size: 40, winning: true)),
                            if (result.bonusNumber != null)
                              LottoBall(number: result.bonusNumber!, size: 40, selected: true),
                          ],
                        ),
                        if (result.bonusNumber != null)
                          const Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Text('Gold ball = bonus', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                          ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Jackpot', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                Text(
                                  Formatters.currency(result.jackpotAmount),
                                  style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text('Winners', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                                Text('${result.winnersCount}', style: const TextStyle(fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
