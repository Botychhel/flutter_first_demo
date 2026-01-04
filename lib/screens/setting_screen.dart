import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting"),
      ),
      body: Column(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Manage Account"),
            trailing: Icon(Icons.arrow_back_ios),
            onTap: (){
              print("tab");
            },
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text("Privacy And Setting"),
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
            leading: Icon(Icons.info,color: Colors.blue,),
            title: Text("About",style: TextStyle(color: Colors.red),),
            trailing: Icon(Icons.arrow_back_ios),
          )

        ],
      ),
    );
  }
}
