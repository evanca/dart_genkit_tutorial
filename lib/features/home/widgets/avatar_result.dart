import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:genkit/genkit.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_decorations.dart';

class AvatarResult extends StatelessWidget {
  const AvatarResult({
    super.key,
    required this.media,
    required this.onStartOver,
  });

  final Media media;
  final VoidCallback onStartOver;

  @override
  Widget build(BuildContext context) {
    final url = media.url;
    final isBase64 = url.startsWith('data:');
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
                  Text(
                    'Your avatar is ready! 🎉',
                    style: TextTheme.of(
                      context,
                    ).titleLarge?.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(height: 32),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: isBase64
                        ? Image.memory(
                            base64Decode(url.split(',').last),
                            width: double.infinity,
                            height: 400,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            url,
                            width: double.infinity,
                            height: 400,
                            fit: BoxFit.cover,
                          ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: onStartOver,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.refresh),
                        SizedBox(width: 12),
                        Text('Start over'),
                      ],
                    ),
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
