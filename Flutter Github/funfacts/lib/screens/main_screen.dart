import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: unused_import, implementation_imports
import 'package:flutter/src/widgets/placeholder.dart';
// ignore: unnecessary_import, implementation_imports
import 'package:flutter/src/widgets/framework.dart';
import 'package:funfacts/screens/settings_screen.dart';
import 'package:dio/dio.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List <dynamic> facts = [];
  bool isLoading =true;
  void getData() async{
    try{
      isLoading = false;
      Response response = await Dio().get("https://github.com/adnanfarooqui2000/flutter_dummy_API/blob/main/facts.json");
      facts = jsonDecode (response.data);
      setState(() {},);
    }
    catch(e){
      isLoading = false ;
      // ignore: avoid_print
      print(e);
    }
  }
  @override
  void initState() {
    getData();
    super.initState();
  }
// Api URL
// https://github.com/adnanfarooqui2000/flutter_dummy_API/blob/main/facts.json
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fun Facts"),
      actions:  [
        InkWell(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return const SettingsScreen();
            }));
          },
          child:const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.settings),
          ),
        )
      ],
      ),
     body: Column(
       children: [
         Expanded(
           child:isLoading ? const Center(
            child: CircularProgressIndicator(),
           ) : PageView.builder(
            scrollDirection: Axis.horizontal,
             itemCount: facts.length,
             itemBuilder: (BuildContext context, int index) {
               // ignore: avoid_unnecessary_containers
               return Container(
                child: Center(
                  child: Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Text(facts[index],textAlign: TextAlign.center,style: const TextStyle(fontSize: 35),),
               )));
             },
           ),
         ),
         // ignore: avoid_unnecessary_containers
         Container(
          child:const Padding(
            padding:  EdgeInsets.all(8.0),
            child:  Text("Swipe Left for More "),
          ),
         )
       ],
     ),
    );
  }
}