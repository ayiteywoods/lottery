import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class LottoBall extends StatelessWidget {
  const LottoBall({
    super.key,
    required this.number,
    this.size = 44,
    this.selected = false,
    this.winning = false,
    this.onTap,
  });

  final int number;
  final double size;
  final bool selected;
  final bool winning;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color bgColor;
    final Color textColor;

    if (winning) {
      bgColor = AppColors.ballWinning;
      textColor = Colors.white;
    } else if (selected) {
      bgColor = AppColors.ballSelected;
      textColor = AppColors.background;
    } else {
      bgColor = AppColors.ballUnselected;
      textColor = AppColors.textPrimary;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected || winning ? Colors.transparent : AppColors.border,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          number.toString().padLeft(2, '0'),
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w700,
            fontSize: size * 0.34,
          ),
        ),
      ),
    );
  }
}
