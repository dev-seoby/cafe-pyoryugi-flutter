import 'package:flutter/material.dart';
import '../models/cafe.dart';

/// null = "전체" 선택 상태를 의미합니다.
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
    final chips = <Widget>[
      _buildChip(context, label: '전체', value: null),
      for (final theme in CafeTheme.values)
        _buildChip(context, label: theme.label, value: theme),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(children: chips),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    required CafeTheme? value,
  }) {
    final isSelected = selected == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onChanged(value),
      ),
    );
  }
}
