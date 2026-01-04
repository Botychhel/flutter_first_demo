import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AssetScreen extends StatelessWidget {
  const AssetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            //load from assets
            Image.asset("assets/images/background.jpg"),

            Text("អង្គរវត្ដ",style: TextStyle(fontSize: 28,fontFamily: "Battambong"),),

            //load from package
            Text("សួរស្ដីអ្នកទាំងអស់គ្នា",
              style: GoogleFonts.battambang(),)
            
          ],
        ),
      ),
    );
  }
}
