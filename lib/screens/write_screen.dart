import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';

/// 새 표류 기록 작성 화면. 목업의 카페 선택 → 별점 → 태그 → 사진 → 본문 순서를 그대로 따릅니다.
class WriteScreen extends StatefulWidget {
  final AppState appState;
  final String? initialCafeId;

  const WriteScreen({super.key, required this.appState, this.initialCafeId});

  @override
  State<WriteScreen> createState() => _WriteScreenState();
}

class _WriteScreenState extends State<WriteScreen> {
  late final TextEditingController _textController;

  AppState get _state => widget.appState;

  @override
  void initState() {
    super.initState();
    if (widget.initialCafeId != null) {
      _state.setDraftCafe(widget.initialCafeId!);
    }
    _textController = TextEditingController(text: _state.draft.text);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _save() {
    final entry = _state.saveDraft();
    if (entry != null) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        final draft = _state.draft;
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    _buildTopBar(context),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
                        children: [
                          const _Label('카페 선택'),
                          SizedBox(
                            height: 38,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _state.cafes.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final cafe = _state.cafes[i];
                                final selected = draft.cafeId == cafe.id;
                                return GestureDetector(
                                  onTap: () => _state.setDraftCafe(cafe.id),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: selected ? AppColors.brand : AppColors.surface,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: selected ? AppColors.brand : AppColors.border),
                                    ),
                                    child: Text(
                                      cafe.name,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: selected ? AppColors.background : const Color(0xFF5C4D3D),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 18),
                          const _Label('별점'),
                          Row(
                            children: List.generate(5, (i) {
                              final n = i + 1;
                              final filled = n <= draft.rating;
                              return Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: GestureDetector(
                                  onTap: () => _state.setDraftRating(n),
                                  child: Icon(
                                    filled ? Icons.star : Icons.star_border,
                                    size: 26,
                                    color: filled ? AppColors.brand : const Color(0xFFDCD0BB),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 18),
                          const _Label('태그'),
                          Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: _state.tags.map((tag) {
                              final selected = draft.tags.contains(tag);
                              return GestureDetector(
                                onTap: () => _state.toggleDraftTag(tag),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: selected ? AppColors.brandTint : AppColors.surface,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: selected ? AppColors.brand : AppColors.border),
                                  ),
                                  child: Text(
                                    '#$tag',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: selected ? AppColors.brand : const Color(0xFF5C4D3D),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 18),
                          const _Label('사진 추가'),
                          Row(
                            children: List.generate(4, (i) {
                              final filled = i < draft.photos;
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: GestureDetector(
                                  onTap: _state.addDraftPhoto,
                                  child: Container(
                                    width: 64,
                                    height: 64,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: filled ? AppColors.filmStripeLight : AppColors.surface,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: AppColors.border, style: BorderStyle.solid),
                                    ),
                                    child: filled
                                        ? const Text('FILM', style: TextStyle(fontFamily: 'monospace', fontSize: 7, color: AppColors.filmLabel))
                                        : const Text('+', style: TextStyle(fontSize: 20, color: Color(0xFFB9A98A))),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 18),
                          const _Label('오늘의 표류 일기'),
                          TextField(
                            controller: _textController,
                            onChanged: _state.setDraftText,
                            maxLines: 6,
                            style: const TextStyle(fontSize: 13.5, height: 1.6, color: AppColors.textPrimary),
                            decoration: InputDecoration(
                              hintText: '이 카페에서의 하루를 적어보세요...',
                              hintStyle: const TextStyle(color: AppColors.textMuted),
                              filled: true,
                              fillColor: AppColors.surface,
                              contentPadding: const EdgeInsets.all(12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.border),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.border),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [AppColors.background, AppColors.background.withOpacity(0)],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                    child: GestureDetector(
                      onTap: draft.isReady ? _save : null,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: draft.isReady ? AppColors.brand : const Color(0xFFC9BBA0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '표류 기록 남기기',
                          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.background),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.close, size: 16, color: AppColors.textPrimary),
            ),
          ),
          Expanded(
            child: Text(
              '새 표류 기록',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
    );
  }
}
