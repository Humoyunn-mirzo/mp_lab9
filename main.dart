import 'package:flutter/material.dart';
import 'task1.dart';
import 'task2.dart';
import 'task3.dart';
import 'task4.dart';
import 'task5.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final int selectedTask = 5;

  @override
  Widget build(BuildContext context) {
    Widget bodyWidget;

    switch (selectedTask) {
      case 1:
        bodyWidget = Task1Widget();
        break;
      case 2:
        bodyWidget = Task2Widget();
        break;
      case 3:
        bodyWidget = Center(child: Task3Counter());
        break;
      case 4:
        bodyWidget = Task4HomePage();
        break;
      case 5:
        bodyWidget = Task5AnimatedContainer();
        break;
      default:
        bodyWidget = Center(child: Text('Please select a valid task number'));
    }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Advanced UI Design Tasks')),
        body: bodyWidget,
      ),
    );
  }
}
