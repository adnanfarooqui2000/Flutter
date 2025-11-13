import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AddTodo extends StatefulWidget {
void Function({required String todotext})addtodo;


   AddTodo({super.key, required this.addtodo});

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
  TextEditingController todotext = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
       const Text("Add ToDo"),
        TextField(
          onSubmitted: (value){
              if (todotext.text == "") {
            } else {
              widget.addtodo(todotext: todotext.text);
            }
            todotext.text = "";
          },
          autofocus: true,
          controller: todotext,
          decoration: const InputDecoration(hintText: "Write Your Contain Here. "),
          
        ),
        ElevatedButton(onPressed: (){
          if (todotext.text == "") {
              } else {
                widget.addtodo(todotext: todotext.text);
              }
              todotext.text = "";
        }, child:const Text("Add ToDo"))
      ],
    );
  }
}