import 'package:flutter/material.dart';
import 'task2.dart';
import 'task3.dart';

class Task4HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTitle(text: 'Welcome to the Homepage', color: Colors.blue),
          SizedBox(height: 20),
          Task3Counter(),
        ],
      ),
    );
  }
}
