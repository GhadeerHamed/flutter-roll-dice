import 'dart:math';

import 'package:flutter/material.dart';

final randomazer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  int diceRoll = 2;

  void rollDice() {
    setState(() {
      diceRoll = randomazer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/dice-images/dice-$diceRoll.png', width: 200),
        const SizedBox(height: 20),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 28),
            backgroundColor: const Color.fromARGB(255, 138, 91, 219),
          ),
          child: const Text("Roll Dice"),
        ),
      ],
    );
  }
}
