import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_text_field.dart';
import 'diary_provider.dart';

class AddEditEntryScreen extends ConsumerStatefulWidget {
  const AddEditEntryScreen({super.key});

  @override
  ConsumerState<AddEditEntryScreen> createState() => _AddEditEntryScreenState();
}

class _AddEditEntryScreenState extends ConsumerState<AddEditEntryScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  String _selectedMood = 'HAPPY';
  bool _isSummarizing = false;

  final Map<String, String> _moods = {
    'EXCITED': '🤩',
    'HAPPY': '😊',
    'NEUTRAL': '😐',
    'SAD': '😔',
    'ANGRY': '😡',
  };

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _handleSummarize() async {
    if (_contentController.text.isEmpty) return;
    
    setState(() => _isSummarizing = true);
    try {
      final summary = await ref.read(diaryProvider.notifier).getSummary(_contentController.text);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(summary),
            backgroundColor: AppColors.accentLavender,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSummarizing = false);
    }
  }

  Future<void> _handleSave() async {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) return;

    await ref.read(diaryProvider.notifier).addEntry(
      title: _titleController.text,
      content: _contentController.text,
      mood: _selectedMood,
    );
    
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Entry")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("How are you feeling?", style: AppTypography.bodyMedium),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _moods.entries.map((entry) {
                final isSelected = _selectedMood == entry.key;
                return GestureDetector(
                  onTap: () => setState(() => _selectedMood = entry.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.accentIndigo.withOpacity(0.2) : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? AppColors.accentIndigo : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Text(entry.value, style: const TextStyle(fontSize: 28)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            AppTextField(
              hintText: "Title",
              controller: _titleController,
            ),
            const SizedBox(height: 16),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              height: 300,
              child: TextField(
                controller: _contentController,
                maxLines: null,
                expands: true,
                style: AppTypography.bodyLarge,
                decoration: InputDecoration(
                  hintText: "Start writing...",
                  hintStyle: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondaryDark),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: _isSummarizing ? "Summarizing..." : "AI Summarize",
                    isLoading: _isSummarizing,
                    color: AppColors.accentLavender,
                    onPressed: _handleSummarize,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AppButton(
                    text: "Save Entry",
                    onPressed: _handleSave,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
