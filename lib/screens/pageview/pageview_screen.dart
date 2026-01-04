import 'package:flutter/material.dart';

class PageviewScreen extends StatefulWidget {
   PageviewScreen({super.key});

  @override
  State<PageviewScreen> createState() => _PageviewScreenState();
}

class _PageviewScreenState extends State<PageviewScreen> {
  var lstImage = [
    'Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s',
    'https://assets-prd.ignimgs.com/2022/08/17/top25animecharacters-blogroll-1660777571580.jpg',
    'https://m.media-amazon.com/images/I/71NnDjm816L._UF1000,1000_QL80_.jpg',
  ];

  int activeIndex = 0;

  final packViewController = PageController(initialPage: 1);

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
              onPageChanged: (index){
                setState(() {
                  activeIndex = index;
                });
              },
              controller: packViewController,
              children: lstImage.map((img) => Image.network(img,
              width: double.infinity,fit: BoxFit.cover,)).toList(),



            ),

          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(lstImage.length, (index) =>
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                                radius: 10,
                    backgroundColor: activeIndex == index ? Colors.red : Colors.grey,

                              ),
                )),
          )
        ],
      ),

    );
  }
}
