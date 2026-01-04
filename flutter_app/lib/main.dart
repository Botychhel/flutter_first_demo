
 import 'package:flutter/material.dart';
import 'package:flutter_app/screen/assets/asset_screen.dart';
import 'package:flutter_app/screen/form_screens.dart';
import 'package:flutter_app/screen/main screen.dart';
import 'package:flutter_app/screen/pageview/pageview_screen.dart';
import 'package:flutter_app/screen/stack_module/stack_screens.dart';

void main(){
  runApp(rootWidget());
}
class rootWidget extends StatelessWidget {
  const rootWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PageviewScreen(),
    );
  }
}
class ColumnExample extends StatelessWidget {
  const ColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Column Example"),
      ),
    );
  }
}

