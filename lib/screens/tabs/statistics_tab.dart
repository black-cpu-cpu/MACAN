import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/order_model.dart';
import '../../widgets/stat_order_item.dart';

class StatisticsTab extends StatelessWidget {
  const StatisticsTab({super.key});

  static final List<DailyStatsModel> _mockStats = [
    const DailyStatsModel(
      date: '07 декабря',
      summary: '16 заказов, 2 900 ₽',
      orders: [
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
      ],
    ),
    const DailyStatsModel(
      date: '06 декабря',
      summary: '16 заказов, 2 900 ₽',
      orders: [
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
        OrderModel(
          time: '16:21 - 00:00',
          address: 'Нахимовский проспект,\nд.29, кв.55',
          price: '290 ₽',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      itemCount: _mockStats.length,
      separatorBuilder: (context, index) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 12.0),
        child: Divider(color: AppTheme.divider, thickness: 1),
      ),
      itemBuilder: (context, index) {
        final dayGroup = _mockStats[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Шапка дня
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dayGroup.date,
                  style: const TextStyle(
                    color: AppTheme.textWhite,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  dayGroup.summary,
                  style: const TextStyle(
                    color: AppTheme.textGrey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Список заказов за день
            ...dayGroup.orders.map(
              (order) => StatOrderItem(
                order: order,
                onMoreTap: () {},
              ),
            ),
          ],
        );
      },
    );
  }
}