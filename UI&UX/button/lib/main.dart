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
      
        appBar: AppBar(title:const Text('This Is Button Class in Flutter',style: TextStyle(fontSize: 40,color: Colors.black,fontWeight: FontWeight.bold),),),
      body: Column(
        children: [
          TextButton(
            onPressed:(){
              print("Text Button got Clicked");
            } ,
            onLongPress: () {
              print("Button Press Long Time");
            },
            child:const Text("Click Here Text Button"),),

            ElevatedButton(
              onPressed:(){
                print("Elevated Button Is Clicked");
              },
               child:const Text("Click On Elevated Button")
               ),
               OutlinedButton(onPressed:(){
                print("Click on OutLined Button");
               }, 
               child:const Text("This is Outline Button")),
                // ignore: prefer_const_constructors
                    IconButton(
              icon:const Icon(Icons.home),
              onPressed: () {
                
                print('Home button pressed!');
              },
            ),
        ],
      ),
      ),
    );
  }
}