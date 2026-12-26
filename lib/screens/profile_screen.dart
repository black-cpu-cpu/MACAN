import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_top_bar.dart';
import '../widgets/custom_tab_bar.dart';
import 'tabs/general_tab.dart';
import 'tabs/withdrawal_tab.dart';
import 'tabs/statistics_tab.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхняя панель
            CustomTopBar(
              onBalanceTap: () {},
              onStatusTap: () {},
              onMenuTap: () {},
            ),
            const SizedBox(height: 12),

            // Заголовок "Профиль"
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Профиль',
                style: TextStyle(
                  color: AppTheme.textWhite,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Вкладки
            CustomTabBar(controller: _tabController),
            const SizedBox(height: 8),

            // Контент вкладок
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  GeneralTab(),
                  WithdrawalTab(),
                  StatisticsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}