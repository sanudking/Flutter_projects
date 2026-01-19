import 'package:flutter/material.dart';

class NewScreen extends StatelessWidget {
  final List<String> action = const [
    "Call of Duty",
    "PUBG Mobile",
    "Free Fire",
    "GTA V",
    "Apex Legends",
    "Valorant",
    "Battlefield",
    "Assassin's Creed",
    "God of War",
    "Far Cry",
    "Call of Duty",
    "PUBG Mobile",
    "Free Fire",
    "GTA V",
    "Apex Legends",
    "Valorant",
    "Battlefield",
    "Assassin's Creed",
    "God of War",
    "Far Cry",
  ];
  final List<String> actionImages = const [
    "assets/img1.png",
    "assets/img2.webp",
    "assets/img3.webp",
    "assets/img4.png",
    "assets/img5.jpg",
    "assets/img6.png",
    "assets/img7.png",
    "assets/img8.avif",
    "assets/img8.png",
    "assets/img9.png",
    "assets/img1.png",
    "assets/img2.webp",
    "assets/img3.webp",
    "assets/img4.png",
    "assets/img5.jpg",
    "assets/img6.png",
    "assets/img7.png",
    "assets/img8.avif",
    "assets/img8.png",
    "assets/img9.png",
  ];
  const NewScreen({super.key});

  @override
  Widget build(BuildContext context) {




    return Scaffold(
      appBar: AppBar(
        title: const Text("Action Games",
          style: TextStyle(
          fontFamily: 'PressStart2P', // Retro/game font (add to pubspec.yaml)
          fontSize: 25,
          color: Colors.amberAccent,
        ),)
        ,
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView.builder(itemBuilder: (context, index){
        return ListTile(
          leading: Image.asset(
            actionImages[index],
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),

            title: Text(action[index]),
            trailing: const Icon(Icons.star,color: Colors.orangeAccent,),
        );
        },
        itemCount: action.length,
      )
    );
  }
}
class NewScreen2 extends StatelessWidget {
  final rpg = const[
    "The Witcher 3",
    "Elden Ring",
    "Skyrim",
    "Dark Souls",
    "Final Fantasy XV",
    "Genshin Impact",
    "Cyberpunk 2077",
    "Persona 5",
    "Dragon Age",
    "Baldur's Gate 3","The Witcher 3",
    "Elden Ring",
    "Skyrim",
    "Dark Souls",
    "Final Fantasy XV",
    "Genshin Impact",
    "Cyberpunk 2077",
    "Persona 5",
    "Dragon Age",
    "Baldur's Gate 3",
  ];
  final List<String> rpgImages = const [
    "assets/rpg1.jpeg",
    "assets/rpg2.jpeg",
    "assets/rpg3.jpeg",
    "assets/rpg4.jpeg",
    "assets/rpg5.jpeg",
    "assets/rpg6.jpeg",
    "assets/rpg7.jpeg",
    "assets/rpg8.jpeg",
    "assets/rpg9.jpeg",
    "assets/rpg10.jpeg","assets/rpg1.jpeg",
    "assets/rpg2.jpeg",
    "assets/rpg3.jpeg",
    "assets/rpg4.jpeg",
    "assets/rpg5.jpeg",
    "assets/rpg6.jpeg",
    "assets/rpg7.jpeg",
    "assets/rpg8.jpeg",
    "assets/rpg9.jpeg",
    "assets/rpg10.jpeg",
  ];
  const NewScreen2({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: const Text("RPG Adventures",
            style: TextStyle(
              fontFamily: 'PressStart2P', // Retro/game font (add to pubspec.yaml)
              fontSize: 25,
              color: Colors.amberAccent,
            ),),
          backgroundColor: Colors.deepPurple,
        ),
        body: ListView.builder(itemBuilder: (context, index){
          return ListTile(
            leading: Image.asset(
              rpgImages[index],
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),

            title: Text(rpg[index]),
            trailing: const Icon(Icons.star,color: Colors.orangeAccent,),
          );
        },
          itemCount: rpg.length,
        )
    );
  }
}
class NewScreen3 extends StatelessWidget {
  final leaderboard = const[
    "Sudhanshu",
    "Rohit Sharma",
    "Liam Wilson",
    "Arjun Mehta",
    "Daniel Smith",
    "Kunal Verma",
    "Ethan Brown",
    "Aman Gupta",
    "Noah Johnson",
    "Rahul Singh","Alex Carter",
    "Rohit Sharma",
    "Liam Wilson",
    "Arjun Mehta",
    "Daniel Smith",
    "Kunal Verma",
    "Ethan Brown",
    "Aman Gupta",
    "Noah Johnson",



  ];
  final scores=const[100000,9000,8000,7000,6000,5000,4000,3000,2000,1000,900,800,700,600,500,400,300,200,100];
  const NewScreen3({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: const Text("The Leaderboard",
            style: TextStyle(
              fontFamily: 'PressStart2P', // Retro/game font (add to pubspec.yaml)
              fontSize: 25,
              color: Colors.amberAccent,
            ),),
          backgroundColor: Colors.deepPurple,
        ),
        body: ListView.builder(itemBuilder: (context, index){
          return ListTile(
            leading: const Icon(Icons.games),

            title: Text(leaderboard[index]),
            subtitle: Text(scores[index].toString()),

          );
        },
          itemCount: leaderboard.length,
        )
    );
  }
}