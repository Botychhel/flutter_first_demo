import 'package:flutter/material.dart';
import 'package:flutter_app/constands/constands.dart';
import 'package:flutter_app/screen/Setting_screens.dart';
import 'package:flutter_app/screen/home_screens.dart';
import 'package:flutter_app/screen/notifications_screen.dart';
import 'package:flutter_app/screen/search_screens.dart';

class ExampleScaffoldScreens extends StatefulWidget {
  ExampleScaffoldScreens({super.key});

  @override
  State<ExampleScaffoldScreens> createState() => _ExampleScaffoldScreensState();
}

class _ExampleScaffoldScreensState extends State<ExampleScaffoldScreens> {
  var _lstScreenIndex = [
    HomeScreens(),
    SearchScreens(),
    NotificationsScreen(),
    SettingScreens()
  ];

  int SelectScreen = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: kBackgroundColor,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: SelectScreen,
        onTap: (index){

          setState(() {
            SelectScreen = index;
          });
          print("curent index $index");
      },
        type: BottomNavigationBarType.fixed,
          items: [BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.notifications),label: "Notification"),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Setting")
          ] ),
      body: _lstScreenIndex[SelectScreen],
    );
  }
}
