import 'package:billionaire_app/add_button.dart';
import 'package:billionaire_app/balance_view.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double balance = 0;

  void add() async{
    setState(() {
      balance = balance +
          500;
           
    });
    // Obtain shared preferences.
final SharedPreferences prefs = await SharedPreferences.getInstance();


// Save an double value to 'decimal' key.
await prefs.setDouble('balance', balance);
    // ignore: avoid_print
    print(balance); 
  }
void loadBalance()async{
      // Obtain shared preferences.
final SharedPreferences prefs = await SharedPreferences.getInstance();
setState(() {
  balance = prefs.getDouble('balance') ?? 0;
}
);
}
@override
  void initState() {
    loadBalance();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.grey[900],
          title: const Text("Billionaire App!"),
        ),
        body: Container(
          color: Colors.blueGrey[700],
          padding: const EdgeInsets.all(20),
          height: double.infinity,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BalanceView(balance: balance),
              AddButton(addFunction:add,),
            ],
          ),
        ),
      ),
    );
  }
} 