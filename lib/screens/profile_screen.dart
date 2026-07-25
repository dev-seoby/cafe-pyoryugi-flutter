import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/cafe.dart';
import '../models/friend.dart';
import '../services/auth_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_placeholder.dart';
import 'friend_screen.dart';

class ProfileScreen extends StatelessWidget {
  final AppState appState;
  final AuthService authService;
  final AppUser user;

  const ProfileScreen({
    super.key,
    required this.appState,
    required this.authService,
    required this.user,
  });

  void _openFriend(BuildContext context, Friend friend) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FriendScreen(appState: appState, friendId: friend.id),
      ),
    );
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('로그아웃 할까요?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('취소')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('로그아웃')),
        ],
      ),
    );
    if (confirmed == true) {
      await authService.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final themeBadges = appState.visitedThemeBadges;
        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16, top: 4),
                    child: IconButton(
                      icon: const Icon(Icons.logout, size: 18, color: AppColors.textMuted),
                      tooltip: '로그아웃',
                      onPressed: () => _confirmSignOut(context),
                    ),
                  ),
                ),
                Column(
                  children: [
                    ClipOval(
                      child: user.photoUrl != null
                          ? Image.network(
                              user.photoUrl!,
                              width: 76,
                              height: 76,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const PhotoPlaceholder(width: 76, height: 76, label: ''),
                            )
                          : const PhotoPlaceholder(width: 76, height: 76, label: ''),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      user.displayName ?? user.email ?? '카페표류자',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 19),
                    ),
                    const SizedBox(height: 3),
                    const Text('혼자 걷다 카페에 표류하는 중', style: TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                  child: Row(
                    children: [
                      _StatBox(value: '${appState.totalCafesVisited}', label: '방문 카페'),
                      const SizedBox(width: 8),
                      _StatBox(value: '${appState.totalVisits}', label: '작성 기록'),
                      const SizedBox(width: 8),
                      const _StatBox(value: '128', label: '팔로워'),
                    ],
                  ),
                ),
                _SectionTitle('다녀온 테마'),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: themeBadges.isEmpty
                        ? [const Text('아직 기록이 없어요', style: TextStyle(fontSize: 12, color: AppColors.textMuted))]
                        : themeBadges
                            .map(
                              (t) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: AppColors.brandTint,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(t.label, style: const TextStyle(fontSize: 11.5, color: AppColors.brand)),
                              ),
                            )
                            .toList(),
                  ),
                ),
                _SectionTitle('사진 갤러리'),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) => const PhotoPlaceholder(borderRadius: 4, label: ''),
                  ),
                ),
                _SectionTitle('함께 표류 중'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: appState.friends.map((f) {
                      final following = appState.isFollowed(f.id);
                      return InkWell(
                        onTap: () => _openFriend(context, f),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.brandLight),
                                child: Text(
                                  f.initial,
                                  style: GoogleFonts.notoSerifKr(fontSize: 14, color: AppColors.textMuted),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(f.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                                    Text(f.bio, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () => appState.toggleFollow(f.id),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: following ? AppColors.brandTint : Colors.transparent,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: AppColors.brand),
                                  ),
                                  child: Text(
                                    following ? '팔로잉' : '팔로우',
                                    style: const TextStyle(fontSize: 11.5, color: AppColors.brand),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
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

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Text(
        title,
        style: GoogleFonts.notoSerifKr(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      ),
    );
  }
}
