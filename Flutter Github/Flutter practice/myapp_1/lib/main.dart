import 'package:flutter/material.dart';
import 'package:myapp_1/icon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          centerTitle: true,
          title:const Padding(
            padding: EdgeInsets.all(8.0),
            child:  Text("Container's\n (Text Widgets, Icon Widgets , Image Widgets , Stack Widgets)",style:TextStyle(fontSize: 20 ,color: Colors.white) ,),
          ),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                margin: const EdgeInsets.all(12),
                height: double.infinity,
                width: 500,
                color: Colors.amber,
                child: const Center(
                  child: Text(
                    "Container 1",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const MyIcon(),
             
              Container(
                margin: const EdgeInsets.all(12),
                height: 300,
                width: 300,
                color: Colors.pinkAccent,
                child: const Center(
                  child:Stack(
                    children: [
                      Center(
                        child: Image(image: AssetImage('image/yy.jpg'),
                        height: double.infinity,
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional.center,
                        child: Text("Welcome to Istanbul",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.red)))

                    ],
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
