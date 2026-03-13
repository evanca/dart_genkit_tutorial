import 'package:flutter/material.dart';
import '../../../shared/theme/app_decorations.dart';
import '../../../shared/theme/app_colors.dart';
import 'emoji_field.dart';
import 'form_header.dart';
import 'generate_button.dart';
import 'input_field.dart';

class GeneratorForm extends StatefulWidget {
  const GeneratorForm({
    super.key,
    required this.isLoading,
    required this.onGenerate,
  });

  final bool isLoading;
  final void Function(String description)? onGenerate;

  @override
  State<GeneratorForm> createState() => _GeneratorFormState();
}

class _GeneratorFormState extends State<GeneratorForm> {
  final _hobbyController = TextEditingController();
  final _artistController = TextEditingController();
  String? _emoji;

  @override
  void dispose() {
    _hobbyController.dispose();
    _artistController.dispose();
    super.dispose();
  }

  void _onGenerate() {
    final parts = <String>[];
    if (_emoji != null) parts.add('Emoji: $_emoji');
    if (_hobbyController.text.trim().isNotEmpty) parts.add('Hobby: ${_hobbyController.text.trim()}');
    if (_artistController.text.trim().isNotEmpty) parts.add('Favorite music artist: ${_artistController.text.trim()}');
    final description = parts.isEmpty ? 'No description provided' : parts.join(', ');
    widget.onGenerate?.call(description);
  }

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
                  EmojiField(onChanged: (emoji) => _emoji = emoji),
                  const SizedBox(height: 24),
                  InputField(
                    label: 'Your favorite hobby?',
                    icon: Icons.star_border,
                    hint: 'e.g. Baking cupcakes, Hiking',
                    controller: _hobbyController,
                  ),
                  const SizedBox(height: 24),
                  InputField(
                    label: 'Favorite music artist',
                    icon: Icons.music_note,
                    hint: 'e.g. Taylor Swift, BTS',
                    controller: _artistController,
                  ),
                  const SizedBox(height: 32),
                  GenerateButton(
                    isLoading: widget.isLoading,
                    onPressed: widget.isLoading ? null : _onGenerate,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
