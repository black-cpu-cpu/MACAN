import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/order_model.dart';

class StatOrderItem extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onMoreTap;

  const StatOrderItem({
    super.key,
    required this.order,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Иконка галочки в круге
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.primaryPurple,
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.check,
              color: AppTheme.primaryPurple,
              size: 16,
            ),
          ),
          const SizedBox(width: 14),

          // Время и адрес
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.time,
                  style: const TextStyle(
                    color: AppTheme.textWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  order.address,
                  style: const TextStyle(
                    color: AppTheme.textGrey,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),

          // Цена и кнопка меню
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                order.price,
                style: const TextStyle(
                  color: AppTheme.textWhite,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onMoreTap,
                child: const Icon(
                  Icons.more_horiz,
                  color: AppTheme.textGrey,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}