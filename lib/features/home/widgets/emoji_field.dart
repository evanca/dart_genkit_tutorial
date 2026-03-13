import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import '../../../shared/theme/app_colors.dart';

class EmojiField extends StatefulWidget {
  const EmojiField({super.key, this.onChanged});

  final ValueChanged<String?>? onChanged;

  @override
  State<EmojiField> createState() => _EmojiFieldState();
}

class _EmojiFieldState extends State<EmojiField> {
  String? _selectedEmoji;

  void _openPicker() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          child: _EmojiPickerSheet(
            onEmojiSelected: (emoji) {
              setState(() => _selectedEmoji = emoji);
              widget.onChanged?.call(emoji);
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = TextTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.mood, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(
              'Describe yourself in an emoji',
              style: textTheme.labelLarge?.copyWith(
                color: isDark ? AppColors.slate200 : AppColors.slate700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _openPicker,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.slate800 : AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.1),
                width: 2,
              ),
            ),
            child: _selectedEmoji != null
                ? Text(_selectedEmoji!, style: const TextStyle(fontSize: 32))
                : Text(
                    'e.g. 🦄 or 🎨',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.slate400,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _EmojiPickerSheet extends StatelessWidget {
  const _EmojiPickerSheet({required this.onEmojiSelected});

  final ValueChanged<String> onEmojiSelected;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = isDark ? AppColors.slate900 : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.15),
            blurRadius: 40,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 20),
          Text(
            'Pick an emoji',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.slate200 : AppColors.slate900,
            ),
          ),
          const SizedBox(height: 16),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: EmojiPicker(
                onEmojiSelected: (_, emoji) => onEmojiSelected(emoji.emoji),
                config: Config(
                height: 450,
                emojiViewConfig: EmojiViewConfig(
                  columns: 8,
                  emojiSizeMax: 32,
                  backgroundColor: fill,
                  buttonMode: ButtonMode.MATERIAL,
                  gridPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                categoryViewConfig: CategoryViewConfig(
                  backgroundColor: fill,
                  indicatorColor: AppColors.primary,
                  iconColor: AppColors.slate400,
                  iconColorSelected: AppColors.primary,
                  backspaceColor: AppColors.primary,
                  dividerColor: AppColors.primary.withValues(alpha: 0.1),
                  initCategory: Category.SMILEYS,
                ),
                bottomActionBarConfig: BottomActionBarConfig(
                  backgroundColor: fill,
                  buttonIconColor: Colors.white,
                  showBackspaceButton: false,
                  showSearchViewButton: true,
                ),
                searchViewConfig: SearchViewConfig(
                  backgroundColor: fill,
                  buttonIconColor: Colors.white,
                  hintText: 'Search emoji...',
                ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
