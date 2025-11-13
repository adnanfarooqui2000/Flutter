import 'package:flutter/material.dart';
import 'package:netflex/screens/home_screen.dart';
import 'package:netflex/screens/new_hot_screen.dart';
import 'package:netflex/screens/search_screen.dart';

class BottomNavbar extends StatelessWidget {
  const BottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        // ignore: sized_box_for_whitespace
        bottomNavigationBar: Container(
          height: 70,
          child: const TabBar(tabs: [
            Tab(
              icon: Icon(Icons.home),
              text: 'Home',
            ),
            Tab(
                icon: Icon(Icons.search),
                text: 'Search',
              ),
              Tab(
                icon: Icon(Icons.photo_library_outlined),
                text: 'New & Hot',
              )
          ],
          indicatorColor: Colors.transparent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          ),
        ),
        body: const TabBarView(children: [
          HomeScreen(),
          SearchScreen(),
          NewHotScreen(),
        ]),
      ),
    );
  }
}