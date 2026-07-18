import 'package:flutter/material.dart';
import '../data/data.dart';

class Mealscreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const Mealscreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    final filteredMeals = meals.where((meal) {
      return meal.categoryNumber == categoryId;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.brown,
      ),
      body: filteredMeals.isEmpty
          ?  Center(
        child: Text(
          "No meals found in this category!",
          style: TextStyle(fontSize: 20, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: filteredMeals.length,
        itemBuilder: (context, index) {
          final meal = filteredMeals[index];
          return Container(
            margin:  EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.brown,
              ),
              borderRadius: BorderRadius.circular(15),

            ),

            child: Column(
              children: [
                ClipRRect(
                  borderRadius:  BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: Image.asset(
                    meal.imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding:  EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        meal.title,
                        style:  TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       SizedBox(height: 5),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                               Icon(Icons.access_time, color: Colors.grey),
                               SizedBox(width: 5),
                              Text("${meal.time} mins"),
                            ],
                          ),
                          Row(
                            children: [
                               Icon(Icons.attach_money, color: Colors.green),
                              Text(
                                "${meal.salary} EGP",
                                style:  TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                       SizedBox(height: 8),
                      // وصف الوجبة لو موجود
                      if (meal.description.isNotEmpty)
                        Text(
                          meal.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}