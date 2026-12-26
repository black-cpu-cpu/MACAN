import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class WithdrawalTab extends StatefulWidget {
  const WithdrawalTab({super.key});

  @override
  State<WithdrawalTab> createState() => _WithdrawalTabState();
}

class _WithdrawalTabState extends State<WithdrawalTab> {
  final TextEditingController _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          const Text(
            'Доступно для снятия',
            style: TextStyle(
              color: AppTheme.textGrey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),

          // Сумма
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              children: [
                TextSpan(
                  text: '120 870 ₽ ',
                  style: TextStyle(
                    color: AppTheme.textWhite,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: '/ из 130 600 ₽',
                  style: TextStyle(
                    color: AppTheme.textGrey,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Ссылка "Почему такая сумма?"
          GestureDetector(
            onTap: () {},
            child: const Text(
              'Почему такая сумма?',
              style: TextStyle(
                color: Color(0xFF7B61FF),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 36),

          // Поле ввода суммы
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.textWhite,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(
              hintText: 'Введите сумму',
              hintStyle: TextStyle(
                color: AppTheme.textWhite,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: AppTheme.primaryPurple,
                  width: 1.5,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: AppTheme.primaryPurple,
                  width: 2.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Заголовок выбора карты
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Выберите карту',
              style: TextStyle(
                color: AppTheme.textGrey,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Строка выбора карты
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                // Иконка карты
                Container(
                  width: 44,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppTheme.textGrey, width: 1),
                    color: const Color(0xFF1C1C1E),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        left: 9,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF636366),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 9,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF48484A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Название карты и стрелка
                const Text(
                  'Карта ****5630',
                  style: TextStyle(
                    color: AppTheme.textWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppTheme.textGrey,
                  size: 18,
                ),

                const Spacer(),

                // Галочка выбора
                const Icon(
                  Icons.check,
                  color: AppTheme.primaryPurple,
                  size: 20,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // Кнопка "Вывести"
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Заявка на вывод создана'),
                    backgroundColor: AppTheme.primaryPurple,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryPurple,
                foregroundColor: AppTheme.textWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Вывести',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}