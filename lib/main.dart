import 'package:exercice/CardItem.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text(
          "G-Store",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          CardItem(name: "esprit", image: "assets/images/esprit.png",),
          CardItem(name: "dead house", image: "assets/images/dead.jpg",),
          CardItem(name: "esprit", image: "assets/images/esprit.png",),
        ],
      ),
    ),
  ));
}

