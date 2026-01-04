import 'package:flutter/material.dart';

class LearnContainerScreen extends StatelessWidget {
  const LearnContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd6e1eb),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.blue,
                offset: Offset(0, 5),
                spreadRadius: 4,
                blurRadius: 10,
              )
            ]
          ),
          width: 300,
          height: 300,
          child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDsleVKu7yGsf1-2NcwtEUeWTk36lh_XddXw&s'),
        ),
      ),
    );
  }
}
