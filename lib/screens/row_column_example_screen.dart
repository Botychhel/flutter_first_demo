import 'package:flutter/material.dart';

class RowColumnExampleScreen extends StatelessWidget {
  const RowColumnExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffd6e1eb),
      appBar: AppBar(
        title: Text("Row"),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
          Container(
            alignment: Alignment.center,
            color: Colors.red,
            width: 100,
            height: 100,
            child: Text("Contaner 1",style: TextStyle(
                color: Colors.white,
              fontSize: 10,
            ),
                ),
          ),

            Container(
              alignment: Alignment.center,
              color: Colors.grey,
              width: 100,
              height: 100,
              child: Text("Contaner 2",style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              ),
            )
            
          ],

        ),
      ),
    );
  }
}
class ColumnExampleScreen extends StatelessWidget {
  const ColumnExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Column Example"),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              color: Colors.red,
              width: 100,
              height: 100,
              child: Text("Contaner 1",style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              ),
            ),

            Container(
              alignment: Alignment.center,
              color: Colors.grey,
              width: 100,
              height: 100,
              child: Text("Contaner 2",style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              ),
            )

          ],
        ),
      ),
    );
  }
}

