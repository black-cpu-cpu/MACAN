import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class GeneralTab extends StatefulWidget {
  const GeneralTab({super.key});

  @override
  State<GeneralTab> createState() => _GeneralTabState();
}

class _GeneralTabState extends State<GeneralTab> {
  bool isHomeZoneSelected = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),

          // Аватар
          Container(
            width: 110,
            height: 110,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFD9D9D9),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.person,
                size: 64,
                color: Colors.black54,
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Имя
          const Text(
            'Macan',
            style: TextStyle(
              color: AppTheme.textWhite,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Рейтинг
          const Text(
            '4,6',
            style: TextStyle(
              color: AppTheme.textWhite,
              fontSize: 52,
              fontWeight: FontWeight.w200,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'рейтинг',
            style: TextStyle(
              color: AppTheme.textGrey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 40),

          // Район для работы
          const Text(
            'Район для работы',
            style: TextStyle(
              color: AppTheme.textGrey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),

          // Переключатель зон
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => setState(() => isHomeZoneSelected = true),
                child: Row(
                  children: [
                    Text(
                      'Домашняя зона',
                      style: TextStyle(
                        color: isHomeZoneSelected
                            ? AppTheme.textWhite
                            : AppTheme.textGrey,
                        fontSize: 14,
                        fontWeight: isHomeZoneSelected
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                    ),
                    if (isHomeZoneSelected) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.check,
                        color: AppTheme.primaryPurple,
                        size: 16,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 40),
              GestureDetector(
                onTap: () => setState(() => isHomeZoneSelected = false),
                child: Row(
                  children: [
                    Text(
                      'Моя локация',
                      style: TextStyle(
                        color: !isHomeZoneSelected
                            ? AppTheme.textWhite
                            : AppTheme.textGrey,
                        fontSize: 14,
                        fontWeight: !isHomeZoneSelected
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                    ),
                    if (!isHomeZoneSelected) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.check,
                        color: AppTheme.primaryPurple,
                        size: 16,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}