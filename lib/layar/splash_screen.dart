
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.nextPage,
  });

  final Widget nextPage;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final AnimationController _floatController;

  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;

  static const Color background = Color(0xFFFFFFFF);
  static const Color terracotta = Color(0xFFA44938);
  static const Color darkBrown = Color(0xFF542820);

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2300),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _textOpacity = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(
        0.55,
        1.0,
        curve: Curves.easeIn,
      ),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(
          0.55,
          1.0,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _mulaiAnimasi();
  }

  Future<void> _mulaiAnimasi() async {
    await _entryController.forward();

    if (!mounted) return;

    _floatController.repeat(reverse: true);

    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return widget.nextPage;
        },
        transitionsBuilder:
            (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 450),
      ),
    );
  }

  @override
  void dispose() {
    _entryController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // LOGO ANIMASI
                    AnimatedBuilder(
                      animation: Listenable.merge([
                        _entryController,
                        _floatController,
                      ]),
                      builder: (context, child) {
                        final gerakan = math.sin(
                              _floatController.value * math.pi,
                            ) *
                            5;

                        return Transform.translate(
                          offset: Offset(0, -gerakan),
                          child: CustomPaint(
                            size: const Size(180, 145),
                            painter: _LogoPainter(
                              progress: _entryController.value,
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 38),

                    // NAMA APLIKASI
                    FadeTransition(
                      opacity: _textOpacity,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.keyboard_double_arrow_down_rounded,
                              color: terracotta,
                              size: 21,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Siperjal',
                              style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.bold,
                                color: darkBrown,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // GARIS LOADING
            Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: SizedBox(
                width: 140,
                height: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedBuilder(
                    animation: _entryController,
                    builder: (context, child) {
                      return LinearProgressIndicator(
                        value: _entryController.value,
                        backgroundColor: const Color(0xFFEADDD8),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(
                          terracotta,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PAINTER LOGO TIGA LAPIS
class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.progress});

  final double progress;

  final List<_LogoLayer> layers = [
    _LogoLayer(
      top: 55,
      start: 0.05,
      end: 0.42,
      color: const Color(0xFF542820),
    ),
    _LogoLayer(
      top: 28,
      start: 0.25,
      end: 0.65,
      color: const Color(0xFFA44938),
    ),
    _LogoLayer(
      top: 0,
      start: 0.45,
      end: 0.85,
      color: const Color(0xFFDCA99B),
    ),
  ];

  Path _buatBentuk() {
    return Path()
      ..moveTo(8, 10)
      ..quadraticBezierTo(5, 5, 13, 4)
      ..lineTo(122, 0)
      ..quadraticBezierTo(129, 0, 133, 5)
      ..lineTo(157, 34)
      ..quadraticBezierTo(162, 41, 152, 44)
      ..lineTo(40, 58)
      ..quadraticBezierTo(33, 59, 28, 53)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final layer in layers) {
      final nilai = ((progress - layer.start) /
              (layer.end - layer.start))
          .clamp(0.0, 1.0);

      if (nilai <= 0) continue;

      final animasi = Curves.easeOutBack.transform(nilai);

      canvas.save();
      canvas.translate(
        8,
        layer.top + (1 - animasi) * 22,
      );

      final path = _buatBentuk();

      canvas.drawShadow(
        path,
        Colors.black.withValues(alpha: 0.16 * nilai),
        4,
        true,
      );

      final paint = Paint()
        ..color = layer.color.withValues(alpha: nilai)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      canvas.drawPath(path, paint);

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LogoPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _LogoLayer {
  const _LogoLayer({
    required this.top,
    required this.start,
    required this.end,
    required this.color,
  });

  final double top;
  final double start;
  final double end;
  final Color color;
}
