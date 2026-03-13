import 'package:flutter/material.dart';
import '../../../shared/theme/app_colors.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.label,
    required this.icon,
    required this.hint,
    this.controller,
  });

  final String label;
  final IconData icon;
  final String hint;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(
              label,
              style: textTheme.labelLarge?.copyWith(
                color: isDark ? AppColors.slate200 : AppColors.slate700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    );
  }
}
