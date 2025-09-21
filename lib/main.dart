import 'package:flutter/material.dart';
import 'package:exercice/CardItem.dart';
import 'package:exercice/DetailsScreen.dart';
import 'package:exercice/signUp.dart'; // <--- Import your SignUpScreen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "G-Store",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        actions: <Widget>[ // <--- Add the actions property
          IconButton(
            icon: const Icon(
              Icons.account_circle, // <--- Use the account_circle icon
              color: Colors.white,    // <--- Set icon color
              size: 40, // <--- Optional: adjust icon size
              //make it top left



            ),
            tooltip: 'Account', // <--- Optional: for accessibility
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const signUp()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          CardItem(
            name: "house of dead",
            image: "assets/images/houseofdead.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailsScreen(
                    itemName: "House of Dead",
                    itemImage: "assets/images/houseofdead.jpg",
                    itemPrice: 300,
                  ),
                ),
              );
            },
          ),
          CardItem(
            name: "the grudge",
            image: "assets/images/thegrudge.jpg",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailsScreen(
                    itemName: "The Grudge",
                    itemImage: "assets/images/thegrudge.jpg",
                    itemPrice: 200,
                  ),
                ),
              );
            },
          ),
          CardItem(
            name: "the abyss",
            image: "assets/images/theabyss.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailsScreen(
                    itemName: "The Abyss",
                    itemImage: "assets/images/theabyss.png",
                    itemPrice: 100,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
