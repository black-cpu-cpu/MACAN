import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomTopBar extends StatelessWidget {
  final VoidCallback? onBalanceTap;
  final VoidCallback? onStatusTap;
  final VoidCallback? onMenuTap;

  const CustomTopBar({
    super.key,
    this.onBalanceTap,
    this.onStatusTap,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          // Кнопка баланса +120 ₽
          GestureDetector(
            onTap: onBalanceTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '+120 ₽',
                style: TextStyle(
                  color: AppTheme.textWhite,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Кнопка статуса "Работаю"
          GestureDetector(
            onTap: onStatusTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryPurple.withOpacity(0.6),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'Работаю',
                    style: TextStyle(
                      color: AppTheme.textWhite,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: AppTheme.textWhite,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          // Троеточие
          IconButton(
            onPressed: onMenuTap,
            icon: const Icon(
              Icons.more_horiz,
              color: AppTheme.textWhite,
            ),
          ),
        ],
      ),
    );
  }
}