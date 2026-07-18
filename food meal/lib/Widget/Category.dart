import 'package:flutter/material.dart';
import '../Screens/Mealscreen.dart';
class Category extends StatelessWidget {
  final String id;
  final String name;
  final String image;
  const Category({super.key,required this.name,required this.image, required this.id});

  @override
  Widget build(context) {

    return  InkWell(
        splashColor: Colors.brown,
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context)=> Mealscreen(categoryId: id, categoryName: name ,)),
          );
        },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 200 ,
          width: double.infinity ,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20)
              ,image: DecorationImage(
              fit: BoxFit.fill,
              image: NetworkImage("$image"))
          ),

          child: Container(
              height: 30 ,
              decoration: BoxDecoration(
                  color: Colors.brown,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20))
              ),
              alignment: Alignment.center,
              child: Text("$name"
                  ,style: TextStyle(fontSize: 20,color: Colors.white)
              )),
        ),
      ),
    );
  }
}
