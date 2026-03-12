import 'package:flutter/material.dart';
import 'widgets/hero_section.dart';
import 'widgets/generator_form.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        painter: _BlobBackgroundPainter(Theme.of(context).brightness),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 48,
              bottom: MediaQuery.of(context).viewInsets.bottom + 48,
            ),
            child: Center(
              child: Column(
                children: const [
                  HeroSection(),
                  GeneratorForm(),
                ],
              ),
            ),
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
