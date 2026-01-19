import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: const Center(child:
          Text("Coin Flipper by Sudhanshu",
            style: TextStyle(
              fontSize: 24,
              color: Colors.white70,
              fontWeight: FontWeight.w900,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Colors.purpleAccent,
                  offset: Offset(2,2),
                ),
              ],
            ),
          ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
            children: [
              Text("Hi "),
              Counter(),
          ],
          )
        ),
      ),
    );
    }
    }
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  String message = "";


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset("assets/coins_$count.png"),
        Text(
          "$message",
          style: TextStyle(
            fontSize: 44,
            color: Colors.white70,
            fontWeight: FontWeight.w900,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.purpleAccent,
                offset: Offset(2,2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              count=Random().nextInt(2);
              if(count==1){
                message="Heads";
              }else{
                message="Tails";
              }
            });
          },
          child: const Text("Flip the coin"),
        ),
      ],
    );
  }
}