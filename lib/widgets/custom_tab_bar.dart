import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomTabBar extends StatelessWidget {
  final TabController controller;

  const CustomTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      indicatorColor: AppTheme.primaryPurple,
      indicatorWeight: 3,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: AppTheme.divider,
      labelColor: AppTheme.textWhite,
      unselectedLabelColor: AppTheme.textGrey,
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      tabs: const [
        Tab(text: 'Общее'),
        Tab(text: 'Вывод средств'),
        Tab(text: 'Статистика'),
      ],
    );
  }
}