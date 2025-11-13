// ignore_for_file: use_build_context_synchronously, avoid_print
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AddBucketListScreen extends StatefulWidget {
  int newIndex;
   AddBucketListScreen({super.key,required this.newIndex});

  @override
  State<AddBucketListScreen> createState() => _AddBucketListScreenState();
}

class _AddBucketListScreenState extends State<AddBucketListScreen> {
  TextEditingController itemText = TextEditingController();
  TextEditingController costText = TextEditingController();
  TextEditingController imageUrlText = TextEditingController();

  Future<void> addData() async {
    Map <String,dynamic> data=  {
        "Completed": false,
       "Item":itemText.text,
       "Cost":costText.text,
       "Image":imageUrlText.text
    };
    try {
    
       Response response = await Dio().patch("https://flutterapitest123-101f6-default-rtdb.firebaseio.com/bucketlist/${widget.newIndex}.json");

      Navigator.pop(context, "Refresh");
    } catch (e) {
      print("Error");
    }
  }
  @override
  Widget build(BuildContext context) {
    var addForm = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Data"),
      ),
      body:  Padding(
        padding:const EdgeInsets.all(8.0),
        child:Form(
          key: addForm,
          child: Column(
            children: [
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                // ignore: body_might_complete_normally_nullable, non_constant_identifier_names
                validator: (Value){
                  if(Value.toString().length<3){
                    return "Must Be Return More Than three";
                  }
                  if(Value==null ||Value.isEmpty){
                    return "This Must Not Be Empty";
                  }
                  else{
                    return null;
                  }
                },
              controller: itemText,
                decoration:const InputDecoration(label: Text("Items")),
              ),
             const SizedBox(height: 30,),
               TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                // ignore: non_constant_identifier_names
                validator: (Value) {
                  if (Value.toString().length < 3) {
                    return "Must Be Return More Than three";
                  }
                  if (Value == null || Value.isEmpty) {
                    return "This Must Not Be Empty";
                  } else {
                    return null;
                  }
                },
              controller: costText,
                decoration:const InputDecoration(label: Text("Estimated Cost")),
              ),
             const SizedBox(
                height: 30,
              ),
          
               TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                // ignore: non_constant_identifier_names
                validator: (Value) {
                  if (Value.toString().length < 3) {
                    return "Must Be Return More Than three";
                  }
                  if (Value == null || Value.isEmpty) {
                    return "This Must Not Be Empty";
                  } else {
                    return null;
                  }
                },
                controller: imageUrlText,
                decoration:const InputDecoration(label: Text("Image URL")),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(child: ElevatedButton(onPressed:(){
                    if(addForm.currentState!.validate()){
                      addData();
                    }
                    
                  }, child: const Text("Add Item"))),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}