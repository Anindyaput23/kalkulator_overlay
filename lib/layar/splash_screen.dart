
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

  static const Color background = Color(0xFFF7EEE8);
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
                    AnimatedBuilder(
                      animation: Listenable.merge([
                        _entryController,
                        _floatController,
                      ]),
                      builder: (context, child) {
                        final gerakan =
                            math.sin(_floatController.value * math.pi) * 5;

                        return Transform.translate(
                          offset: Offset(0, -gerakan),
                          child: CustomPaint(
                            size: const Size(200, 165),
                            painter: _LogoPainter(
                              progress: _entryController.value,
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 38),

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
                        backgroundColor: const Color(0xFFEADBD2),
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

class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.progress});

  final double progress;

  // Membuat bentuk bidang atas seperti jajaran genjang.
  Path _bidangAtas(double x, double y) {
    return Path()
      ..moveTo(x + 45, y)
      ..lineTo(x + 145, y - 25)
      ..lineTo(x + 185, y - 5)
      ..lineTo(x + 85, y + 22)
      ..close();
  }

  // Menggambar satu lapisan dengan sisi 3D.
  void _gambarLapisan(
    Canvas canvas, {
    required double x,
    required double y,
    required Color warna,
    required double ketebalan,
    required double opacity,
  }) {
    if (opacity <= 0) return;

    final atas = _bidangAtas(x, y);

    final titikKiri = Offset(x + 45, y);
    final titikAtas = Offset(x + 145, y - 25);
    final titikKanan = Offset(x + 185, y - 5);
    final titikDepan = Offset(x + 85, y + 22);

    final kiriBawah = titikKiri.translate(0, ketebalan);
    final kananBawah = titikKanan.translate(0, ketebalan);
    final depanBawah = titikDepan.translate(0, ketebalan);

    final sisiKiri = Path()
      ..moveTo(titikKiri.dx, titikKiri.dy)
      ..lineTo(titikDepan.dx, titikDepan.dy)
      ..lineTo(depanBawah.dx, depanBawah.dy)
      ..lineTo(kiriBawah.dx, kiriBawah.dy)
      ..close();

    final sisiDepan = Path()
      ..moveTo(titikDepan.dx, titikDepan.dy)
      ..lineTo(titikKanan.dx, titikKanan.dy)
      ..lineTo(kananBawah.dx, kananBawah.dy)
      ..lineTo(depanBawah.dx, depanBawah.dy)
      ..close();

    // Sisi kiri yang lebih gelap.
    canvas.drawPath(
      sisiKiri,
      Paint()
        ..color = Color.lerp(
          warna,
          const Color(0xFF39201C),
          0.48,
        )!.withValues(alpha: opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Sisi depan.
    canvas.drawPath(
      sisiDepan,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(warna, Colors.black, 0.20)!,
            Color.lerp(warna, Colors.black, 0.48)!,
          ],
        ).createShader(
          Rect.fromPoints(titikDepan, depanBawah),
        )
        ..color = Colors.white.withValues(alpha: opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Permukaan atas dengan gradasi.
    canvas.drawPath(
      atas,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(warna, Colors.white, 0.30)!,
            warna,
            Color.lerp(warna, Colors.black, 0.12)!,
          ],
        ).createShader(
          Rect.fromLTWH(x + 45, y - 25, 140, 47),
        )
        ..color = Colors.white.withValues(alpha: opacity)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Garis cahaya pada permukaan.
    final highlight = Path()
      ..moveTo(x + 54, y + 1)
      ..lineTo(x + 145, y - 22)
      ..lineTo(x + 174, y - 7);

    canvas.drawPath(
      highlight,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.32 * opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );

    // Garis tepi depan.
    canvas.drawLine(
      titikDepan,
      titikKanan,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.18 * opacity)
        ..strokeWidth = 1,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    // Menyesuaikan gambar dengan ukuran CustomPaint.
    canvas.scale(
      size.width / 230,
      size.height / 175,
    );

    // Bayangan keseluruhan logo.
    final shadow = Path()
      ..moveTo(45, 125)
      ..lineTo(145, 100)
      ..lineTo(185, 120)
      ..lineTo(85, 150)
      ..close();

    canvas.drawOval(
      const Rect.fromLTWH(45, 133, 145, 22),
      Paint()
        ..color = const Color(0xFF542820)
            .withValues(alpha: 0.13 * progress)
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          10,
        ),
    );

    // Lapisan bawah.
    _gambarLapisan(
      canvas,
      x: 0,
      y: 82,
      warna: const Color(0xFF542820),
      ketebalan: 13,
      opacity: Curves.easeOutBack.transform(
        ((progress - 0.05) / 0.40).clamp(0.0, 1.0),
      ),
    );

    // Lapisan tengah.
    _gambarLapisan(
      canvas,
      x: 0,
      y: 57,
      warna: const Color(0xFFA44938),
      ketebalan: 12,
      opacity: Curves.easeOutBack.transform(
        ((progress - 0.25) / 0.40).clamp(0.0, 1.0),
      ),
    );

    // Lapisan paling atas.
    _gambarLapisan(
      canvas,
      x: 0,
      y: 32,
      warna: const Color(0xFFDCA99B),
      ketebalan: 11,
      opacity: Curves.easeOutBack.transform(
        ((progress - 0.45) / 0.40).clamp(0.0, 1.0),
      ),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
