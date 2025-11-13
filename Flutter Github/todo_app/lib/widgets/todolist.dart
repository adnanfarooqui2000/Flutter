import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ListTODO extends StatefulWidget {
  List <String> todolist;
  void Function()updateLocalData;
   ListTODO({super.key,required this.todolist, required this.updateLocalData});

  @override
  State<ListTODO> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ListTODO> {
  void itemclicked({required int index}){
showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
                onPressed: () {

                },
                child: const Text("Markred As Done")),
          );
        });
  }
  @override
  Widget build(BuildContext context) {
    return (widget.todolist.isEmpty) ? const Center(child: Text("No Item In The ToDo List ")): ListView.builder(
    itemCount: widget.todolist.length,
    itemBuilder:(BuildContext context ,int index ){
    return Dismissible(
      key: UniqueKey(),
      secondaryBackground: Container(
        color: Colors.green,
        child:const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding
            (padding: EdgeInsets.all(8.0),
            child: Icon(Icons.check),
            )
            ],
        ),
      ),
      background: Container(
        color: Colors.green,
        child:const Row(
          children: [
            Padding
            (padding: EdgeInsets.all(8.0),
            child: Icon(Icons.check),
            )
            ],
        ),

      ),
      onDismissed: (direction){
                          setState(() {
                    widget.todolist.removeAt(index);
                  });
                  widget.updateLocalData();
                  
      },
      child: ListTile(
        onTap: (){
          itemclicked(index:index);
        },
        title: Text(widget.todolist[index]),
      ),
    );
  });
  }
}