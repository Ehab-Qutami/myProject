import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main.dart';
import '../../utils/local_storage/local_storage.dart';

class BackgroundSig extends StatefulWidget {
  final bool fromImageViewer;
  const BackgroundSig({Key? key, this.fromImageViewer = false})
      : super(key: key);

  @override
  State<BackgroundSig> createState() => _BackgroundSigState();
}

class _BackgroundSigState extends State<BackgroundSig> {
  String username = "";

  @override
  void initState() {
    super.initState();

    Get.lazyPut(() => LocalStorage(), fenix: true);

    Get.find<LocalStorage>().fetchUsername().then((value) {
      if (mounted) {
        setState(() {
          username = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (username.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        child: Transform.rotate(
          angle: -10 * math.pi / 180,
          child: CustomPaint(
            painter: _WatermarkPainter(
              text: username,
              color: widget.fromImageViewer
                  ? themeMode == "light" ? Colors.black.withOpacity(.07) : Colors.white24.withOpacity(.03)
                  : Colors.black.withOpacity(.07),
            ),
          ),
        ),
      ),
    );
  }
}

class _WatermarkPainter extends CustomPainter {
  final String text;
  final Color color;

  _WatermarkPainter({required this.text, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (text.trim().isEmpty) return;

    final textStyle = TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: color,
    );

    final tp = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    final stepX = tp.width + 24;
    final stepY = tp.height + 8;

    for (double y = -stepY; y < size.height + stepY; y += stepY) {
      for (double x = -stepX; x < size.width + stepX; x += stepX) {
        tp.paint(canvas, Offset(x, y));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _WatermarkPainter oldDelegate) {
    return oldDelegate.text != text || oldDelegate.color != color;
  }
}


