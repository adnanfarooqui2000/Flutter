// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
// ignore: must_be_immutable
class ViewItemScreen extends StatefulWidget {
  String title;
  String image;
  int index;
   ViewItemScreen({super.key,required this.title, required this.image, required this.index});

  @override
  State<ViewItemScreen> createState() => _ViewItemScreenState();
}

class _ViewItemScreenState extends State<ViewItemScreen> {
 Future <void> deleteData()async{
  Navigator.pop(context);
try{
Response response = await Dio().delete("https://flutterapitest123-101f6-default-rtdb.firebaseio.com/bucketlist/${widget.index}.json");

      Navigator.pop(context,"Refresh");

}
catch(e){
  print("Error");
}
  }
  Future <void> markAsRead()async{
  Map <String,dynamic> data={
    "Completed":true
  };
try{
Response response = await Dio().patch("https://flutterapitest123-101f6-default-rtdb.firebaseio.com/bucketlist/${widget.index}.json",data: data);

      Navigator.pop(context,"Refresh");

}
catch(e){
  print("Error");
}
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ignore: unnecessary_string_interpolations
      appBar: AppBar(
        actions: [PopupMenuButton(
          onSelected: (value) {
            if (value==1){
              showDialog(context: context, builder: (context){
                return  AlertDialog(title: const Text("Are You Sure To Delete This Item ?"),
                actions: [
                  InkWell(
                    onTap: (){
                    Navigator.pop(context);
                    },
                    child:const Text("Cancel")),
                 InkWell(
                  onTap: deleteData,
                  child: const Text("Confirm")),
                ],);
              });
            }
            if (value==2){
              markAsRead();
            }
          },
          itemBuilder:(context){
          return [
            const PopupMenuItem(
              value: 1,
              child: Text("Delete")),
            const PopupMenuItem(
              value: 2,
              child: Text("Mark As Read")),
          ];
        })],
        title: Text(widget.title),),
      body: Column(
        children: [
          Expanded(
            child: Container(
              height: 500,
              width: double.infinity,
              decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: NetworkImage( widget.image))),
            ),
          ),
        ],
      ),
    );
  }
}