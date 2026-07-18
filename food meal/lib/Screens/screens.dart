import 'package:flutter/material.dart';
import '../Widget/Category.dart';
import '../data/data.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Meal App",
          style: TextStyle(
            fontSize: 40,
            fontStyle: FontStyle.italic,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: ListView.builder(
        itemCount: category.length,
        itemBuilder: (context, index) {
          return Category(
            id: category[index].id,
            name: category[index].name,
            image: category[index].image,
          );
        },
      ),
    );
  }
}