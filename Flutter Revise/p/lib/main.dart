import 'package:flutter/material.dart';
void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Welcome',textDirection: TextDirection.ltr,style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600,color: Colors.brown),
        )
        ,backgroundColor: Colors.white,),
        body: Center(
          child: ListView(
            scrollDirection: Axis.vertical,
            // reverse: true,
           children : [Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width:100,height: 100,color: Colors.amber,
                child:const Text("This Is Container 1",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),),
            ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.orange,
                  child:const Text(
                    "This Is Container 2",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 100,height: 100,color: Colors.pink,
                  child: const Text(
                    "This Is Container 3",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),),
              ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                                width:100,height: 100,color: Colors.green,
                                child:const Text("This Is Container 4",
                                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey,
                  child:const Text(
                    "This Is Container 5",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
              width:100,height: 100,color: Colors.indigo,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("This Is Container 6",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              ),)
            ],
          ),
        ),
      ),
    );
  }
}