import 'package:flutter/material.dart';
// ignore: unused_import, implementation_imports
import 'package:flutter/src/widgets/placeholder.dart';
// ignore: unnecessary_import, implementation_imports
import 'package:flutter/src/widgets/framework.dart';
import 'package:funfacts/providers/theme_provider.dart';
import 'package:funfacts/widgets/theme_switcher.dart';
import 'package:provider/provider.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Settings"),),
      body: Column(
        children: [
          const ThemeSwitcher(),
          ElevatedButton(onPressed: (){}, child:const Text("Update Global State Value")),
          Text(themeProvider.dataToUpdate)
        ],
      ),
    );
  }
}