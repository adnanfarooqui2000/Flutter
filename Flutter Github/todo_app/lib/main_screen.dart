import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/app_todo.dart';
import 'package:todo_app/widgets/todolist.dart';
import 'package:url_launcher/url_launcher.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<String> todolist = [];

  // Method to add a todo
  void addtodo({required String todotext}) {
    if (todolist.contains(todotext)) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Already Exists"),
            content: const Text("This Todo Data Already Exists"),
            actions: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Text("Close"),
              )
            ],
          );
        },
      );
      return;
    }

    setState(() {
      todolist.add(todotext);
    });

    Navigator.pop(context);
    updateLocalData(); // Save todo list to SharedPreferences
  }

  // Update the local data to SharedPreferences
  void updateLocalData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('todolist', todolist);
  }

  // Load data from SharedPreferences
  void loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      todolist = (prefs.getStringList("todolist") ?? []);
    });
  }

  // Show bottom sheet to add todo
  void showAddTodoBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            height: 200,
            child: AddTodo(
              addtodo: addtodo, // Pass the addtodo function to AddTodo widget
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadData(); // Load data when the screen initializes
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.blueGrey[900],
        onPressed: showAddTodoBottomSheet,
        child: const Icon(Icons.add, color: Colors.white),
         
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              color: Colors.blueGrey[900],
              height: 200,
              width: double.infinity,
              child: const Center(
                child: Text(
                  "TODO APP!",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            ListTile(
              onTap: () {
                launchUrl(Uri.parse(
                    "https://www.example.com")); // Replace with valid URL
              },
              leading: const Icon(Icons.person),
              title: const Text("About Us",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ListTile(
              onTap: () {
                launchUrl(Uri.parse("mailto:adnanfarooqui2000@gmail.com"));
              },
              leading: const Icon(Icons.mail),
              title: const Text("Contact Us",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("TODO App!"),
        
      ),
      body: ListTODO(
        todolist: todolist,
        updateLocalData: updateLocalData,
      ),
    );
  }
}
