import 'package:flutter/material.dart';

class AnimatedGradientColor extends StatefulWidget {
  const AnimatedGradientColor({super.key});

  @override
  _AnimatedGradientColorState createState() => _AnimatedGradientColorState();
}

class _AnimatedGradientColorState extends State<AnimatedGradientColor>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: const [Colors.red, Colors.purple, Colors.blue],
              stops: [0, _controller.value, 1],
            ),
          ),
        );
      },
    );
  }
}
