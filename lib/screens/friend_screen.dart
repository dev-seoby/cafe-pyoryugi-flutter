import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_placeholder.dart';

class FriendScreen extends StatelessWidget {
  final AppState appState;
  final String friendId;

  const FriendScreen({super.key, required this.appState, required this.friendId});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final friend = appState.friends.firstWhere((f) => f.id == friendId);
        final following = appState.isFollowed(friendId);

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  _BackButton(onTap: () => Navigator.of(context).pop()),
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Container(
                          width: 76,
                          height: 76,
                          decoration: const BoxDecoration(shape: BoxShape.circle),
                          clipBehavior: Clip.antiAlias,
                          child: const PhotoPlaceholder(label: ''),
                        ),
                        const SizedBox(height: 10),
                        Text(friend.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 19)),
                        const SizedBox(height: 3),
                        Text(friend.bio, style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _StatBox(value: '${friend.cafesVisited}', label: '방문 카페'),
                      const SizedBox(width: 8),
                      _StatBox(value: '${friend.mutual}', label: '함께 간 카페'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => appState.toggleFollow(friend.id),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: following ? AppColors.brandTint : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.brand),
                      ),
                      child: Text(
                        following ? '팔로잉' : '팔로우',
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.brand),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;

  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(value, style: appMonoStyle(fontSize: 18, color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: const Icon(Icons.arrow_back_ios_new, size: 15, color: AppColors.textPrimary),
      ),
    );
  }
}
