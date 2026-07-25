import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';
import 'write_screen.dart';

/// 하단 5탭(홈/지도/글쓰기FAB/즐겨찾기/프로필) 네비게이션을 담당하는 셸.
class RootShell extends StatefulWidget {
  final AppState appState;
  final AuthService authService;
  final AppUser user;

  const RootShell({
    super.key,
    required this.appState,
    required this.authService,
    required this.user,
  });

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeScreen(appState: widget.appState),
      MapScreen(appState: widget.appState),
      FavoritesScreen(appState: widget.appState),
      ProfileScreen(appState: widget.appState, authService: widget.authService, user: widget.user),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _tabIndex, children: tabs),
      ),
      bottomNavigationBar: _BottomBar(
        currentIndex: _tabIndex,
        onSelect: (i) => setState(() => _tabIndex = i),
        onWrite: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => WriteScreen(appState: widget.appState)),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onWrite;

  const _BottomBar({
    required this.currentIndex,
    required this.onSelect,
    required this.onWrite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.92),
        border: const Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          _NavItem(
            icon: Icons.home_outlined,
            label: '홈',
            active: currentIndex == 0,
            onTap: () => onSelect(0),
          ),
          _NavItem(
            icon: Icons.explore_outlined,
            label: '지도',
            active: currentIndex == 1,
            onTap: () => onSelect(1),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: const Offset(0, -22),
                  child: GestureDetector(
                    onTap: onWrite,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.brand,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.brand.withOpacity(0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.add, color: AppColors.background, size: 22),
                    ),
                  ),
                ),
              ],
            ),
          ),
          _NavItem(
            icon: Icons.bookmark_border,
            label: '즐겨찾기',
            active: currentIndex == 2,
            onTap: () => onSelect(2),
          ),
          _NavItem(
            icon: Icons.person_outline,
            label: '프로필',
            active: currentIndex == 3,
            onTap: () => onSelect(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.brand : AppColors.textFaint;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 10, color: color)),
          ],
        ),
      ),
    );
  }
}
