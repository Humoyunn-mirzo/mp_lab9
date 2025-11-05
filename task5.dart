import 'package:flutter/material.dart';
import 'dart:math';

class Task5AnimatedContainer extends StatefulWidget {
  @override
  _Task5AnimatedContainerState createState() => _Task5AnimatedContainerState();
}

class _Task5AnimatedContainerState extends State<Task5AnimatedContainer> {
  double _width = 100;
  double _height = 100;
  Color _color = Colors.blue;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(8);

  void _changeProperties() {
    final random = Random();
    setState(() {
      _width = 100 + random.nextInt(200).toDouble();
      _height = 100 + random.nextInt(200).toDouble();
      _color = Color.fromRGBO(
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
        1,
      );
      _borderRadius = BorderRadius.circular(random.nextInt(100).toDouble());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: _changeProperties,
        child: AnimatedContainer(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: _color,
            borderRadius: _borderRadius,
          ),
          duration: Duration(seconds: 1),
          curve: Curves.easeInOut,
          alignment: Alignment.center,
          child: Text(
            'Tap Me',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
      ),
    );
  }
}
