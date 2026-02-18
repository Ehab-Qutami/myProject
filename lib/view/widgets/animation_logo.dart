import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../main.dart';

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({Key? key}) : super(key: key);

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLight = themeMode == "light" || themeMode == "custom";
    const Color buttonBlue = Color(0xFF1E40AF);
    final Color cardBg = isLight ? Colors.white : const Color(0xff2e2e2e);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: Container(
        width: Get.width < 600 ? 150 : 235,
        height: Get.height < 600 ? 120 : 235,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: isLight
                ? [buttonBlue.withValues(alpha: 0.4), buttonBlue.withValues(alpha: 0.11)]
                : [Colors.white, Colors.white.withValues(alpha:0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Container(
              color: cardBg,
              child: Center(
                child: Image.asset(
                  "assets/identity1234.png",
                  height: Get.width < 600 ? 100 : 150,
                  fit: BoxFit.contain,
                  color: isLight ? AppColors.blockedColor : AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class FloatingAnimatedIcon extends StatefulWidget {
  final Widget child;
  final double offsetValue;
  final Duration duration;

  const FloatingAnimatedIcon({
    super.key,
    required this.child,
    this.offsetValue = 5.0,
    this.duration = const Duration(seconds: 2),
  });

  @override
  State<FloatingAnimatedIcon> createState() => _FloatingAnimatedIconState();
}

class _FloatingAnimatedIconState extends State<FloatingAnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
    _animation = Tween<double>(
        begin: -widget.offsetValue, end: widget.offsetValue)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}