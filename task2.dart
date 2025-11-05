import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;

  const CustomTitle({Key? key, required this.text, required this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 24,
        color: color,
      ),
    );
  }
}

class Task2Widget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomTitle(text: 'Hello, Flutter!', color: Colors.blue),
          SizedBox(height: 20),
          CustomTitle(text: 'Reusable Widget', color: Colors.red),
        ],
      ),
    );
  }
}
