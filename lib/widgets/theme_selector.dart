import 'package:flutter/material.dart';

import '../models/cafe.dart';
import '../theme/app_theme.dart';

/// 홈 화면 상단의 투어 테마 필터 칩. null = "전체" 선택 상태.
class ThemeSelector extends StatelessWidget {
  final CafeTheme? selected;
  final ValueChanged<CafeTheme?> onChanged;

  const ThemeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _chip(label: '전체', value: null),
          for (final theme in CafeTheme.values) _chip(label: theme.label, value: theme),
        ],
      ),
    );
  }

  Widget _chip({required String label, required CafeTheme? value}) {
    final isSelected = selected == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => onChanged(value),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.brand : AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isSelected ? AppColors.brand : AppColors.border),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              color: isSelected ? AppColors.background : const Color(0xFF5C4D3D),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
