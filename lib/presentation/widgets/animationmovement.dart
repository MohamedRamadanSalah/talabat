import 'package:flutter/material.dart';

class AnimatedImage extends StatelessWidget {
  final AnimationController controller;
  final String asset;
  final Alignment alignment;
  final Offset beginOffset;
  final double distance;
  final double maxScale;
  final double width;
  final Curve curve;

  const AnimatedImage({
    Key? key,
    required this.controller,
    required this.asset,
    this.alignment = Alignment.center,
    this.beginOffset = const Offset(0, 1),
    this.distance = 150,
    this.maxScale = 1.1,
    this.width = 200,
    this.curve = Curves.easeInOutBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {





    final move = Tween<Offset>(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: curve));

    final scale = Tween<double>(
      begin: 0.8,
      end: maxScale,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    final opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));






    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Align(
          alignment: alignment,
          child: Transform.translate(
            offset: move.value * distance,
            child: Transform.scale(
              scale: scale.value,
              child: Opacity(
                opacity: opacity.value,
                child: Image.asset(
                  asset,
                  width: width,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
