import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflex/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflex ',
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Colors.white,
            fontSize: 24
          ),
          bodyMedium: TextStyle(
            color: Colors.white,
            fontSize: 20
          )
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple).copyWith(surface: Colors.black),
        fontFamily:GoogleFonts.ptSans().fontFamily,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
// Api Key == 885ac3744aa63a641fa46464c5cc870c
// Api Read Access Token
// eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4ODVhYzM3NDRhYTYzYTY0MWZhNDY0NjRjNWNjODcwYyIsIm5iZiI6MTczOTk2MzAzMy4xMTIsInN1YiI6IjY3YjViYTk5OWUzMmY3MmI0ZDg4YzkwOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.42SAMqPwxrGm99uW7l_5COviIoQNF949zX_JJVQrRHc