import 'package:flutter/material.dart';

class StackScreens extends StatelessWidget {
  StackScreens({super.key});

  List lstImage = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack Widget"),
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Image.network("https://cdn.britannica.com/49/94449-050-ECB0E7C2/Angkor-Wat-temple-complex-Cambodia.jpg",
                width: double.infinity,fit: BoxFit.cover,height: 200,),
              Positioned(
                bottom: -50,
                right: 0,
                left: 0,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 55,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage("https://images.stockcake.com/public/6/d/5/6d51c2a4-4b11-406f-97df-98d469fc27bb_large/elegant-anime-profile-stockcake.jpg"),
                  ),
                ),
              )
            ],
          ),
           SizedBox(
             height: 55,
           ),
           Text("Boty chhel",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

          SizedBox(
            height: 20,
          ),

          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                  crossAxisSpacing: 5,
              mainAxisSpacing: 5),
              children: List.generate(lstImage.length,
                  (index) => Image.network(lstImage[index]) )

            ),
          )
        ],


      ),
    );
  }
}
