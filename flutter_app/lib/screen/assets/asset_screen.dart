import 'package:flutter/material.dart';

class AssetScreen extends StatelessWidget {
  const AssetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          children: [
           Image.asset('assets/images/angkorwat.jpg')
          ],
        ));
  }
}
