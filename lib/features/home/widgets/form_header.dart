import 'package:flutter/material.dart';
import '../../../shared/theme/app_colors.dart';

class FormHeader extends StatelessWidget {
  const FormHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Text(
          'Tell us your story ✨',
          textAlign: TextAlign.center,
          style: textTheme.displaySmall?.copyWith(
            color: isDark ? AppColors.slate100 : AppColors.slate900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Let's craft an avatar that's 100% you.",
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge?.copyWith(
            color: isDark ? AppColors.slate400 : AppColors.slate500,
          ),
        ),
      ],
    );
  }
}
