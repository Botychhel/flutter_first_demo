import 'package:flutter/material.dart';

class StackScreens extends StatelessWidget {
   StackScreens({super.key});

  var lstImage = [
    'https://mir-s3-cdn-cf.behance.net/project_modules/hd_webp/108089180721037.650fb50bd637a.png',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcdA7Yr9Cz_Qgg4xUONxP5i4Yhz8TEgy9D_g&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcdA7Yr9Cz_Qgg4xUONxP5i4Yhz8TEgy9D_g&s',
   'https://mir-s3-cdn-cf.behance.net/project_modules/hd_webp/108089180721037.650fb50bd637a.png',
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
              Image.network("https://cdn.wallpapersafari.com/23/97/YDm7uw.jpg",width: double.infinity,
              fit: BoxFit.cover,height: 200,),
              Positioned(
                left: 0,
                right: 0,
                bottom: -50,
                child: CircleAvatar(
                  radius: 55,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcdA7Yr9Cz_Qgg4xUONxP5i4Yhz8TEgy9D_g&s"),
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 60,

          ),
          Text("Boty Chhel",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
          SizedBox(
            height: 60,
          ),
          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5),
              children: List.generate(lstImage.length, (index) => Image.network(lstImage[index])),
            ),
          )
        ],
      ),
    );
  }
}
