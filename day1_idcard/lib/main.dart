import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        backgroundColor: Colors.purple[900],
        body:SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundImage: NetworkImage("https://i.ibb.co/0PFqBLT/Whats-App-Image-2025-11-24-at-16-22-40-1.jpg"),
              ),
              const Text(
                "SUDHANSHU KUMAR",
                style: TextStyle(
                  fontFamily: "Pacifico",
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
              ),
              ),
              Text(
                  "A new Flutter Developer",
                  style: TextStyle(
                  fontFamily: "Source Sans Pro",
                  color: Colors.purple[100],
                  fontSize:20,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,

              ),
              ),
              SizedBox(
                height: 20,
                width: 150,
                child: Divider(
                  color: Colors.purple[100],
                ),


              ),
              const Card(
                margin: EdgeInsets.symmetric(vertical: 10,horizontal: 25),
                child: ListTile(
                  leading: Icon(
                    Icons.phone,
                    color: Colors.purple,
                  ),
                  title: Text(
                    "+1 0127878787",
                    style: TextStyle(
                      color: Colors.purple,
                      fontFamily: "Source Sans Pro",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const Card(
                margin: EdgeInsets.symmetric(vertical: 10,horizontal: 25),
                child: ListTile(
                  leading: Icon(
                    Icons.email,
                    color: Colors.purple,
                  ),
                  title: Text(
                    "sudhanshu@gmail.com",
                    style: TextStyle(
                      color: Colors.purple,
                      fontFamily: "Source Sans Pro",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),



              ),
              ),
            ],

          ),

        ),
      ),
    );
  }
}
