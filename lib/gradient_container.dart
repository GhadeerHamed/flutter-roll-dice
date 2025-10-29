import 'package:flutter/material.dart';
import 'package:tutorial/dice_roller.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatefulWidget {
  const GradientContainer(this.startColor, this.endColor, {super.key});
  const GradientContainer.blue({super.key})
    : startColor = Colors.blue,
      endColor = Colors.lightBlue;

  final Color startColor;
  final Color endColor;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  String _diceImage = 'assets/dice-images/dice-2.png';
  @override
  void initState() {
    super.initState();
    _diceImage = _diceImage;
  }

  void rollDice() {
    setState(() {
      _diceImage = 'assets/dice-images/dice-4.png';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [widget.startColor, widget.endColor],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
