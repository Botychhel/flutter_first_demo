import 'package:flutter/material.dart';
import 'package:flutter_first_demo/screens/assets/asset_screen.dart';
import 'package:flutter_first_demo/screens/auth/login_screen.dart';
import 'package:flutter_first_demo/screens/login_example.dart';
import 'package:flutter_first_demo/screens/main_screen.dart';
import 'package:flutter_first_demo/screens/pageview/pageview_screen.dart';
import 'package:flutter_first_demo/screens/product_screen.dart';
import 'package:flutter_first_demo/screens/row_column_example_screen.dart';
import 'package:flutter_first_demo/screens/stack_module/stack_screens.dart';

void main(){
  runApp(ExampleStatlessWidget());
}
class ExampleStatlessWidget extends StatelessWidget {
  const ExampleStatlessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  LoginExample(),
    );
  }
}

// class ExampleStatefulWidget extends StatefulWidget {
//   const ExampleStatefulWidget({super.key});
//
//   @override
//   State<ExampleStatefulWidget> createState() => _ExampleStatefulWidgetState();
// }
//
// class _ExampleStatefulWidgetState extends State<ExampleStatefulWidget> {
//   var isActive = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Example Stateful Widget "),
//       ),
//       body: Checkbox(
//     onChanged: (value){
//       setState(() {
//         isActive= !isActive;
//       });
//     },
//     value: isActive,
//     ),
//     );
//   }
// }
//
//
//
//
// class HomeScreen extends StatelessWidget {
//    HomeScreen({super.key});
//   var IsActive = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Scatless widget"),
//       ),
//       body: Checkbox(
//         onChanged: (value){
//           IsActive= !IsActive;
//         },
//         value: IsActive,
//       )
//
//       );
//   }
// }
//




























// import 'package:flutter_first_demo/screens/learn_container_screen.dart';
// void main(){
//   runApp(rootWedget());
// }
// class rootWedget extends StatelessWidget {
//   const rootWedget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: LearnContainerScreen()
//     );
//   }
// }
// class HomeScreen extends StatefulWidget {
//   HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   var counter = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Counter App"),
//       ),
//       body: Center(
//
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("You can push the button this many time"),
//             Text("${counter.toString()}",style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 28,
//             ),),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: (){
//           counter ++;
//           print("counter $counter");
//           //refresh ui
//           setState(() {
//
//           });
//         },
//         child: Icon((Icons.add)),
//       ),
//     );
//   }
// }
//
//
// 