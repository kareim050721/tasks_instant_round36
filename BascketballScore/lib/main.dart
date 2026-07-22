import 'package:flutter/material.dart';
void main(){
  runApp(SCOREAPP(),);
}
class SCOREAPP extends StatefulWidget {
   SCOREAPP({super.key});

  @override
  State<SCOREAPP> createState() => _SCOREAPPState();
}

class _SCOREAPPState extends State<SCOREAPP> {
  int? scoreB=0;
  int? scoreA=0;
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Basketball Score",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          backgroundColor: Colors.deepOrange,
        ),
        body: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding:EdgeInsets.all(8.0),
                      child: Text("Team A "),
                    ),
                    Padding(
                      padding:EdgeInsets.all(10),
                      child: Text("$scoreA ",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreA= scoreA! + 3;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+3 THROW",style: TextStyle(fontSize: 20),) ,),
                    ),                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreA= scoreA! + 2;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+2 THROW",style: TextStyle(fontSize: 20),) ,),
                    ),                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreA= scoreA! + 1;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+1 THROW",style: TextStyle(fontSize: 20),) ,),
                    )

                  ],
                )),
                 SizedBox(
                    height: 200, // حددي الارتفاع اللي يعجبك للخط
                    child: VerticalDivider(
                      color: Colors.grey, // لون الخط
                      thickness: 1,       // سُمك الخط
                    ),
                  ),

                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding:EdgeInsets.all(8.0),
                      child: Text("Team B "),
                    ),
                    Padding(
                      padding:EdgeInsets.all(10),
                      child: Text("$scoreB ",style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreB= scoreB! + 3;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+3 THROW",style: TextStyle(fontSize: 20),) ,),
                    ),                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreB= scoreB! + 2;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+2 THROW",style: TextStyle(fontSize: 20),) ,),
                    ),                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MaterialButton(onPressed: (){
                        setState(() {
                          scoreB= scoreB! + 1;
                        });
                      },color: Colors.deepOrange,
                        child: Text("+1 THROW",style: TextStyle(fontSize: 20),) ,),
                    )

                  ],
                )),
              ],
            ),
            SizedBox(
              height: 250,
            ),
        MaterialButton(onPressed: (){
          scoreA=0;
          scoreB=0;
          setState(() {
          });
        },color: Colors.deepOrange,
          child: Text(" RESET",style: TextStyle(fontSize: 20),),
        )
          ],
        ),
      ),
    );
  }
}
