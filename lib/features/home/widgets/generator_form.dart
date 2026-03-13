import 'package:flutter/material.dart';
import '../../../shared/theme/app_decorations.dart';
import '../../../shared/theme/app_colors.dart';
import 'emoji_field.dart';
import 'form_header.dart';
import 'generate_button.dart';
import 'input_field.dart';

class GeneratorForm extends StatelessWidget {
  const GeneratorForm({
    super.key,
    required this.isLoading,
    required this.onGenerate,
  });

  final bool isLoading;
  final VoidCallback? onGenerate;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      constraints: const BoxConstraints(maxWidth: 600),
      width: double.infinity,
      decoration: AppDecorations.cardBox(isDark: isDark),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Stack(
          children: [
            Positioned(
              top: 32,
              right: 32,
              child: Opacity(
                opacity: 0.05,
                child: Icon(
                  Icons.auto_fix_high,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const FormHeader(),
                  const SizedBox(height: 40),
                  const EmojiField(),
                  const SizedBox(height: 24),
                  const InputField(
                    label: 'Your favorite hobby?',
                    icon: Icons.star_border,
                    hint: 'e.g. Baking cupcakes, Hiking',
                  ),
                  const SizedBox(height: 24),
                  const InputField(
                    label: 'Favorite music artist',
                    icon: Icons.music_note,
                    hint: 'e.g. Taylor Swift, BTS',
                  ),
                  const SizedBox(height: 32),
                  GenerateButton(isLoading: isLoading, onPressed: onGenerate),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
