import 'package:flutter/material.dart';
import 'main2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[400], // Dark game-themed background
      appBar: AppBar(
        centerTitle: true, // Title centered
        title: const Text(
          "Game Store By Sudhanshu",
          style: TextStyle(
            fontFamily: 'PressStart2P', // Retro/game font (add to pubspec.yaml)
            fontSize: 25,
            color: Colors.amberAccent,
          ),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             // Moves "Welcome" slightly upwards
            Text(
              "Welcome, Player!",
              style: TextStyle(
                fontFamily: 'PressStart2P', // Game-style font
                fontSize: 28,
                color: Colors.lightGreenAccent,
                shadows: [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 3,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40), // Space before buttons
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // button bg
                foregroundColor: Colors.amberAccent, // button text
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: const TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: 22,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NewScreen(),
                  ),
                );
              },
              child: const Text("Action Games"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.amberAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: const TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: 22,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NewScreen2(),
                  ),
                );
              },
              child: const Text("RPG Adventures"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.amberAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: const TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: 22,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NewScreen3(),
                  ),
                );
              },
              child: const Text("The Leaderboard"),
            ),
          ],
        ),
      ),
    );
  }
}