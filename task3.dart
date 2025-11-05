import 'package:flutter/material.dart';

class Task3Counter extends StatefulWidget {
  @override
  _Task3CounterState createState() => _Task3CounterState();
}

class _Task3CounterState extends State<Task3Counter> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: _decrement,
          child: Text('-'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            '$_counter',
            style: TextStyle(fontSize: 24),
          ),
        ),
        ElevatedButton(
          onPressed: _increment,
          child: Text('+'),
        ),
      ],
    );
  }
}
