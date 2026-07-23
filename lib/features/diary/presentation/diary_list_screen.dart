import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_view.dart';
import 'diary_provider.dart';

class DiaryListScreen extends ConsumerWidget {
  const DiaryListScreen({super.key});

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case 'HAPPY': return '😊';
      case 'EXCITED': return '🤩';
      case 'NEUTRAL': return '😐';
      case 'SAD': return '😔';
      case 'ANGRY': return '😡';
      default: return '✨';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diaryAsync = ref.watch(diaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Diary Timeline")),
      body: diaryAsync.when(
        data: (entries) => entries.isEmpty 
          ? EmptyStateView(
              icon: Icons.auto_stories_outlined,
              title: "Your story starts here",
              subtitle: "Capture your thoughts and moments. Let AI help you find insights.",
              actionButton: SizedBox(
                width: 200,
                child: AppButton(
                  text: "Write First Entry",
                  onPressed: () => context.push('/diary/new'),
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 100),
              itemCount: entries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return AppCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat('MMM dd, yyyy').format(entry.timestamp),
                            style: AppTypography.caption.copyWith(
                              color: AppColors.textSecondaryDark,
                            ),
                          ),
                          Text(
                            _getMoodEmoji(entry.mood),
                            style: const TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.title,
                        style: AppTypography.heading2.copyWith(fontSize: 20),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: (100 * index).ms)
                 .fadeIn(duration: 400.ms)
                 .slideY(begin: 0.2, end: 0, curve: Curves.easeOutQuad);
              },
            ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: diaryAsync.maybeWhen(
        data: (entries) => entries.isEmpty ? null : Padding(
          padding: const EdgeInsets.only(bottom: 16, right: 8),
          child: SizedBox(
            width: 140,
            child: AppButton(
              text: "New Entry",
              icon: const Icon(Icons.add, color: Colors.white, size: 20),
              onPressed: () => context.push('/diary/new'),
            ),
          ),
        ),
        orElse: () => null,
      ),
    );
  }
}
