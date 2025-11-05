import 'package:flutter/material.dart';

class Task1Widget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(width: 50, height: 50, color: Colors.red),
              Container(width: 50, height: 50, color: Colors.blue),
            ],
          ),
          SizedBox(height: 20),
          Column(
            children: [
              Container(width: 50, height: 50, color: Colors.green),
              Container(width: 50, height: 50, color: Colors.orange),
            ],
          ),
          SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              Container(width: 50, height: 50, color: Colors.purple),
              Container(width: 50, height: 50, color: Colors.yellow),
              Container(width: 50, height: 50, color: Colors.cyan),
              Container(width: 50, height: 50, color: Colors.pink),
            ],
          ),
        ],
      ),
    );
  }
}
