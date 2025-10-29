import 'package:flutter/material.dart';
import 'package:tutorial/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: GradientContainer(
            const Color.fromARGB(198, 2, 15, 113),
            const Color.fromARGB(232, 79, 19, 190),
          ),
        ),
      ),
    ),
  );
}
