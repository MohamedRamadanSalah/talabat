import 'dart:async';
import 'package:flutter/material.dart';
import '../../widgets/animationmovement.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({Key? key}) : super(key: key);

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, 'Onboardingpage1');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          AnimatedImage(
            controller: _controller,
            asset: 'assets/icons/gg.png',
            alignment: Alignment.topLeft,
            beginOffset: const Offset(-0.8, -0.8),
            distance: 200,
            maxScale: 1.1,
            width: 180,
          ),


          AnimatedImage(
            controller: _controller,
            asset: 'assets/icons/Logo.jpg',
            alignment: Alignment.center,
            beginOffset: const Offset(0, 1),
            distance: 250,
            maxScale: 1.2,
            width: 240,
            curve: Curves.easeOutBack,
          ),


          AnimatedImage(
            controller: _controller,
            asset: 'assets/icons/circulerorage.png',
            alignment: Alignment.bottomRight,
            beginOffset: const Offset(0.8, 0.8),
            distance: 200,
            width: 160,
          ),
        ],
      ),
    );
  }
}
