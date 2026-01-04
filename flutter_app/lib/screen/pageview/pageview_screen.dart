import 'package:flutter/material.dart';

class  PageviewScreen extends StatefulWidget {
   PageviewScreen ({super.key});

  @override
  State<PageviewScreen> createState() => _PageviewScreenState();
}

class _PageviewScreenState extends State<PageviewScreen> {
  var lstImage = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s',
    'https://wallpapers.com/images/hd/anime-profile-picture-of-tanjiro-kamado-b3bkt91v6p4vj5xq.jpg',
    'https://wallpapers.com/images/hd/anime-profile-picture-of-tanjiro-kamado-b3bkt91v6p4vj5xq.jpg'
  ];

  final pageController = PageController(viewportFraction: 1,initialPage: 1);

  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text("Page View"),
      ),
      body: Column(
        children: [
          SizedBox(
            height: size.width * 0.7,
            child: PageView(
              controller: pageController,
              onPageChanged: (index){

                setState(() {
                  activeIndex = index;

                });
              },
              children: lstImage.map((img) =>
                 Image.network(img,width: double.infinity,
                fit: BoxFit.cover,),
              ).toList(),
            ),


          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(lstImage.length,(index) => CircleAvatar(
              radius: 10,
              backgroundColor: activeIndex == index ? Colors.red : Colors.grey,
            )),
          )
        ],
      ),
    );
  }
}
