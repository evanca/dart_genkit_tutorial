import 'package:flutter/material.dart';
import 'home_controller.dart';
import 'widgets/avatar_result.dart';
import 'widgets/error_banner.dart';
import 'widgets/hero_section.dart';
import 'widgets/generator_form.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: _BlobBackgroundPainter(Theme.of(context).brightness),
        child: SafeArea(
          bottom: false,
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              return SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 48,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 48,
                ),
                child: Center(
                  child: Column(
                    children: [
                      const HeroSection(),
                      if (_controller.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        ErrorBanner(message: _controller.errorMessage!),
                      ],
                      const SizedBox(height: 24),
                      if (_controller.generatedMedia != null)
                        AvatarResult(
                          media: _controller.generatedMedia!,
                          onStartOver: _controller.reset,
                        )
                      else
                        GeneratorForm(
                          isLoading: _controller.isLoading,
                          onGenerate: _controller.isLoading
                              ? null
                              : () => _controller.generateAvatar(
                                  'Flutter enthusiast',
                                ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BlobBackgroundPainter extends CustomPainter {
  final Brightness brightness;

  _BlobBackgroundPainter(this.brightness);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFF9947EB).withValues(alpha: 0.05)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

    final paint2 = Paint()
      ..color = const Color(0xFFFF85C0).withValues(alpha: 0.05)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

    // Top left blob
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.1), 300, paint1);

    // Bottom right blob
    canvas.drawCircle(Offset(size.width * 0.9, size.height * 0.9), 300, paint2);
  }

  @override
  bool shouldRepaint(covariant _BlobBackgroundPainter oldDelegate) {
    return oldDelegate.brightness != brightness;
  }
}
