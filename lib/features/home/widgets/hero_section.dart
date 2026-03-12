import 'package:flutter/material.dart';
import '../../../shared/theme/app_colors.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1100),
      margin: const EdgeInsets.only(bottom: 80),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _buildTextContent(context, isDark, isDesktop)),
                const SizedBox(width: 80),
                _buildImageContent(context, isDark),
              ],
            )
          : Column(
              children: [
                _buildTextContent(context, isDark, isDesktop),
                const SizedBox(height: 48),
                _buildImageContent(context, isDark),
              ],
            ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isDark, bool isDesktop) {
    return Column(
      crossAxisAlignment:
          isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        RichText(
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: isDesktop ? 72 : 48,
              fontWeight: FontWeight.w900,
              height: 1.1,
              letterSpacing: -1,
              color: isDark ? AppColors.slate100 : AppColors.slate900,
              fontFamily: 'Plus Jakarta Sans',
            ),
            children: const [
              TextSpan(text: 'Your cuteness,\n'),
              TextSpan(
                text: 'digitally',
                style: TextStyle(color: AppColors.primary),
              ),
              TextSpan(text: ' reimagined.'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Be among the first to turn your unique vibe into a whimsical 3D avatar. Just tell us your story, and we\'ll spin it into visual magic—no design skills needed!',
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          style: TextStyle(
            fontSize: isDesktop ? 20 : 18,
            fontWeight: FontWeight.w500,
            height: 1.6,
            color: isDark ? AppColors.slate400 : AppColors.slate600,
          ),
        ),
      ],
    );
  }

  Widget _buildImageContent(BuildContext context, bool isDark) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 440),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -40,
            left: -40,
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentYellow.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentYellow.withValues(alpha: 0.2),
                    blurRadius: 40,
                    spreadRadius: 40,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            right: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 40,
                    spreadRadius: 40,
                  ),
                ],
              ),
            ),
          ),
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary.withValues(alpha: 0.05),
                    AppColors.accentPink.withValues(alpha: 0.05),
                  ],
                ),
                border: Border.all(
                  color: isDark ? AppColors.slate700.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.5),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                // Source: https://lh3.googleusercontent.com/aida-public/AB6AXuCmDf0oUBABQJq6HmWQiZQo3tgkOTDvO-8MA_IFcFF2syaYdgPl72U_1VTraTH0olG84Qqo4XA9eQabc-2Ax_DM4IKMg2uh29e1TOAf5t6Yq4CmpL5nL-QCVA_UCB0mS3Z7PStBCFxKYEPdAnddo26Sot83s64JVbqXgQSH9_yrntnp3_XMpH148IXoWDDWc9CfaG1IMQ_Sxtq2aJn5-XbLDCNzEOT9VlubTHqxSJ_BxQHAHvq8B7UHl2X4LWve6lxxjWNUwfScgg
                child: Image.asset(
                  'assets/images/hero_avatar.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
