import 'package:flutter/material.dart';
import 'package:flutter_first_demo/screens/home_screen.dart';
import 'package:flutter_first_demo/screens/notification_screen.dart';
import 'package:flutter_first_demo/screens/search_screen.dart';
import 'package:flutter_first_demo/screens/setting_screen.dart';

import '../constants/constants.dart';

class ExampleScaffoldScreen extends StatefulWidget {
   ExampleScaffoldScreen({super.key});

  @override
  State<ExampleScaffoldScreen> createState() => _ExampleScaffoldScreenState();
}
   var _lstScreenIndex = [
     NewFeedScreen(),
     SearchScreen(),
     NotificationScreen(),
     SettingScreen(),

   ];
    int selectScreen= 0;

class _ExampleScaffoldScreenState extends State<ExampleScaffoldScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      // drawer: Drawer(
      //   child: Column(
      //     children: [UserAccountsDrawerHeader(
      //       accountName: Text("Boty chhel"),
      //       accountEmail: Text("botychhel@gmail"),
      //       currentAccountPicture: Image.network("https://static.vecteezy.com/system/resources/previews/029/271/062/non_2x/avatar-profile-icon-in-flat-style-male-user-profile-illustration-on-isolated-background-man-profile-sign-business-concept-vector.jpg"),),
      //       ListTile(
      //         leading: Icon(Icons.home),
      //         title: Text("Home"),
      //         trailing: Icon(Icons.arrow_back_ios),
      //
      //       ),
      //       ListTile(
      //         leading: Icon(Icons.home),
      //         title: Text("Home"),
      //         trailing: Icon(Icons.arrow_back_ios),
      //
      //       )
      //     ],
      //   ),
      //
      // ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectScreen,
        onTap: (index){
          setState(() {
            selectScreen = index;
          });

          // print("cureen index $index");
        },
        type: BottomNavigationBarType.fixed,
        items: [BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications),label: "Notification"),
          BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Setting")
        ],
      ),


      body: _lstScreenIndex[selectScreen],
    );
  }
}
