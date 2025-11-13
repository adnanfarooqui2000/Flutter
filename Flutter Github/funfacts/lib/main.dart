import 'package:flutter/material.dart';
import 'package:funfacts/providers/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:funfacts/screens/main_screen.dart';
void main(){
  runApp(ChangeNotifierProvider(
    create: (context) {
      return ThemeProvider();
    },
    child: const MyApp()));
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);

    return  MaterialApp(
      theme: themeProvider.isDarkMode ?ThemeData.dark(useMaterial3: true)
                                      :ThemeData.light(useMaterial3: true),
      home:const MainScreen(),
    );
  }
}