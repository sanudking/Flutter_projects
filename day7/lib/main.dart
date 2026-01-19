import 'package:flutter/material.dart';
import 'admin.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  final _controller = TextEditingController();
  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  void sendConfession() async {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    await FirebaseFirestore.instance
        .collection('confessions')
        .add({
          'message': text,
          'timestamp': FieldValue.serverTimestamp(),
        });

    _controller.clear();
    SnackBar(content: Text('Confession sent'),duration: const Duration(seconds: 1),);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Builder(
        builder: (context) => Scaffold(
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminPanel()),
              );
            },
            child: const Text("Open Admin Panel"),
          ),
        ),
        appBar: AppBar(title: const Text('Anon Confession Box')),
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 100,),
              Padding(
                padding: EdgeInsets.all(50),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Enter text',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: sendConfession,
                child: const Text("Send Confession"),
              ),


            ],
          ),

        ),
      ),
      ),
    );
  }
}
