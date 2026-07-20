import 'package:flutter/material.dart';
import '../models/cafe.dart';

class CafeCard extends StatelessWidget {
  final Cafe cafe;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const CafeCard({
    super.key,
    required this.cafe,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text(cafe.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(cafe.location, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(cafe.viewDescription),
              if (cafe.needsVerification)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '⚠️ 위치·정보 검증 필요',
                    style: TextStyle(color: Colors.orange.shade700, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        leading: CircleAvatar(
          backgroundColor: _themeColor(cafe.theme).withOpacity(0.15),
          child: Text(cafe.theme.label.substring(0, 1),
              style: TextStyle(color: _themeColor(cafe.theme), fontWeight: FontWeight.bold)),
        ),
        trailing: IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.redAccent : null),
          onPressed: onFavoriteTap,
        ),
        isThreeLine: true,
      ),
    );
  }

  Color _themeColor(CafeTheme theme) {
    switch (theme) {
      case CafeTheme.forest:
        return Colors.green;
      case CafeTheme.ocean:
        return Colors.blue;
      case CafeTheme.city:
        return Colors.purple;
    }
  }
}
