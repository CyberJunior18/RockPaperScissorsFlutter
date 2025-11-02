import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: RockPaperScissorsGame(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RockPaperScissorsGame extends StatefulWidget {
  @override
  _RockPaperScissorsGameState createState() => _RockPaperScissorsGameState();
}

class _RockPaperScissorsGameState extends State<RockPaperScissorsGame> {
  final List<String> choices = ['✊', '✌️', '🖐️'];
  String userChoice = '❓';
  String computerChoice = '❓';
  int userScore = 0;
  int computerScore = 0;
  String result = '';
  String resultEmoji = '';

  void play(String userPick) {
    final compPick = choices[Random().nextInt(3)];
    String outcome;
    if (userPick == compPick) {
      outcome = 'Tie';
      resultEmoji = '😐';
    } else if ((userPick == '✊' && compPick == '✌️') ||
        (userPick == '✌️' && compPick == '🖐️') ||
        (userPick == '🖐️' && compPick == '✊')) {
      outcome = 'You Win';
      userScore++;
      resultEmoji = '😄';
    } else {
      outcome = 'You Lose';
      computerScore++;
      resultEmoji = '😞';
    }
    print('User: $userPick | Computer: $compPick | Result: $outcome');
    setState(() {
      userChoice = userPick;
      computerChoice = compPick;
      result = outcome;
    });
  }

  void resetGame() {
    print('Game reset');
    setState(() {
      userChoice = '❓';
      computerChoice = '❓';
      userScore = 0;
      computerScore = 0;
      result = '';
      resultEmoji = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Let's Play Rock-Paper-Scissors",
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 30),
            Text(
              'You: $userChoice',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Computer: $computerChoice',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Buttons first
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: choices.map((choice) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ElevatedButton(
                    onPressed: () => play(choice),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(20),
                    ),
                    child: Text(choice, style: TextStyle(fontSize: 32)),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            // Result goes here, between buttons and score
            if (result.isNotEmpty)
              Text('$result $resultEmoji', style: TextStyle(fontSize: 28)),

            SizedBox(height: 20),

            Text(
              'Your Score: $userScore    Computer Score: $computerScore',
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 20),

            IconButton(
              icon: Icon(Icons.refresh, size: 32, color: Colors.red),
              onPressed: resetGame,
            ),
          ],
        ),
      ),
    );
  }
}
