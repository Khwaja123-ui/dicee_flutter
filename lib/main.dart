
import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {



  Random random = Random();
  int diceNumber = 4;

  updateDice(){
    diceNumber = random.nextInt(6) + 1;

    print(diceNumber);setState(() {
      diceNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ludo Star"),
      ),
      body: Center(
        child: InkWell(
          onTap: () {

updateDice();

          },
          child: Container(
            child: Image.asset('assets/images/$diceNumber.png'),
          ),
        ),
      ),
    );
  }
}
