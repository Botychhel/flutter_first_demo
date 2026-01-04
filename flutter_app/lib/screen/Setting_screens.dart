import 'package:flutter/material.dart';

class SettingScreens extends StatelessWidget {
  const SettingScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting"),
      )
      ,
      body: Column(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Manage Account"),
            trailing: Icon(Icons.arrow_back_ios),
            onTap: (){
              print("dara");
            },
            
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text("Privacy Setting"),
            trailing: Icon(Icons.arrow_back_ios),

          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notification"),
            trailing: Icon(Icons.arrow_back_ios),
          ),
          ListTile(
          leading: Icon(Icons.settings),
         title: Text("App Setting"),
            trailing: Icon(Icons.arrow_back_ios),
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text("About As"),
            trailing: Icon(Icons.arrow_back_ios),

          ),
        ],
      ),
    );
  }
}