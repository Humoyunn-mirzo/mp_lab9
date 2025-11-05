import 'package:flutter/material.dart';

class Task6AnimatedLogo extends StatefulWidget {
  @override
  _Task6AnimatedLogoState createState() => _Task6AnimatedLogoState();
}

class _Task6AnimatedLogoState extends State<Task6AnimatedLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(1.5, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  void _startAnimation() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SlideTransition(
          position: _animation,
          child: FlutterLogo(size: 100),
        ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: _startAnimation,
          child: Text('Move Flutter Logo'),
        ),
      ],
    );
  }
}
