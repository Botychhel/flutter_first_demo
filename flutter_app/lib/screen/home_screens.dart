import 'package:flutter/material.dart';

List<Map<String,dynamic>>  _lstProfile =
    [
      {'name' : 'Boty chhel',
        'profileUrl' : 'https://i.pinimg.com/736x/fa/d5/e7/fad5e79954583ad50ccb3f16ee64f66d.jpg',

      },
      {'name' : 'Dara',
        'profileUrl' : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-WoNTV5Iqd7l55tb11topeuCYHVVw2_A3Ag&s',

      },
      {'name' : 'Chhel',
        'profileUrl' : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcdA7Yr9Cz_Qgg4xUONxP5i4Yhz8TEgy9D_g&s',

      },
      {'name' : 'heng',
        'profileUrl' : 'https://wallpapers.com/images/featured/cool-anime-6kbwj9794wpnsfr1.jpg',

      },

    ];
class Post {
  final String name;
  final String profileUrl;
  final String caption;
  final String postUrl;
  Post({required this.name,required this.profileUrl,required this.caption,required this.postUrl});
}

class HomeScreens extends StatelessWidget {
   HomeScreens({super.key});

  List<Post> posts = [
    Post (
      name : 'theanea',
      profileUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-WoNTV5Iqd7l55tb11topeuCYHVVw2_A3Ag&s',
      caption : 'Hello would',
      postUrl : 'https://t4.ftcdn.net/jpg/06/22/22/17/360_F_622221708_Gg16ZdaNSixeaIORq9MuuT4w9VWTkYw4.jpg',
    ),
    Post (
      name : 'btboy',
      profileUrl: 'https://editorial.rottentomatoes.com/wp-content/uploads/2024/05/EWKA_Superman-Rep3.jpg?w=600',
      caption : 'Omgggggggggggggg',
      postUrl : 'https://m.media-amazon.com/images/I/61Rx9tHudUL._UF1000,1000_QL80_.jpg',
    )

  ];

  // List<Map <String,dynamic>> posts = [
  //   {'name' : 'theanea',
  //     'profileUrl' : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-WoNTV5Iqd7l55tb11topeuCYHVVw2_A3Ag&s',
  //     'caption' : 'Hello Would',
  //     'postUrl' : 'https://t4.ftcdn.net/jpg/06/22/22/17/360_F_622221708_Gg16ZdaNSixeaIORq9MuuT4w9VWTkYw4.jpg'
  //   },
  //   {'name' : 'btboy',
  //     'profileUrl' : 'https://editorial.rottentomatoes.com/wp-content/uploads/2024/05/EWKA_Superman-Rep3.jpg?w=600',
  //     'caption' : 'Omgggggggggggggg',
  //     'postUrl' : 'https://m.media-amazon.com/images/I/61Rx9tHudUL._UF1000,1000_QL80_.jpg'
  //   },
  //   {'name' : 'btboy',
  //     'profileUrl' : 'https://editorial.rottentomatoes.com/wp-content/uploads/2024/05/EWKA_Superman-Rep3.jpg?w=600',
  //     'caption' : 'Omgggggggggggggg',
  //     'postUrl' : 'https://m.media-amazon.com/images/I/61Rx9tHudUL._UF1000,1000_QL80_.jpg'
  //   },
  // ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Facebook",style: TextStyle(color: Colors.blue),),
        actions: [
          IconButton(onPressed: (){},
            icon: Icon(Icons.notifications),)
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
        Container(
          color: Colors.white,
          height: 130,
          child: ListView.builder(
        itemCount: _lstProfile.length,
           scrollDirection: Axis.horizontal,
        itemBuilder: (context,index){
          final story = _lstProfile[index];
         return Padding(
           padding: const EdgeInsets.only(right: 20,left: 10,top: 20),
           child: Column(
             children: [
               CircleAvatar(
                 radius: 40,
                 backgroundImage: NetworkImage(story['profileUrl']),
               ),
               Text(story['name']),

             ],
           ),
         );
        },
          ),
        ),
            SizedBox(
              height: 10,
            ),
            //post saction

            for(var post in posts)
            Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundImage: NetworkImage(post.profileUrl),

                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(post.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
                                    ),
                                    Text("cambodia .8 hour a go",style: TextStyle(fontSize: 12),)
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                            IconButton(onPressed: (){},
                              icon: Icon(Icons.more_vert),)
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20,top: 5,bottom: 10),
                          child: Text(post.caption),
                        ),
                        Column(
                          children: [
                            Image.network(post.postUrl)
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                CircleAvatar(
                                  radius: 9,
                                  backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWEPMiQFkIsY6CQ7zZTIMpwD_bNrRyE76dXA&s"),
                                ), CircleAvatar(
                                    radius: 9,
                                    backgroundImage: NetworkImage("https://mir-s3-cdn-cf.behance.net/project_modules/hd_webp/108089180721037.650fb50bd637a.png"),
                                  ),
                                  CircleAvatar(
                                    radius: 9,
                                    backgroundImage: NetworkImage("https://images.winudf.com/v2/image1/bmV0LndsbHBwci5ib3lzX2FuaW1lX3Byb2ZpbGVfcGljdHVyZXNfc2NyZWVuXzBfMTY3MjE3MzQ4Nl8wNDM/screen-0.jpg?fakeurl=1&type=.jpg"),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text("127",style: TextStyle(fontWeight: FontWeight.normal),),
                                  ),
                                ],

                              ),
                              Row(
                                children: [
                                  Text("52 comments  . 30 repostS",style: TextStyle(fontSize: 10),),
                                ],
                              )

                            ],
                          ),
                        ),
                        Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            IconButton(onPressed: (){},icon: Icon(Icons.favorite_outlined)),
                            IconButton(onPressed: (){},icon: Icon(Icons.comment_bank_outlined)),
                            IconButton(onPressed: (){},icon: Icon(Icons.share)),
                            IconButton(onPressed: (){},icon: Icon(Icons.send)),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            // Container(
            //   color: Colors.white,
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(vertical: 10),
            //     child: Column(
            //       children: [
            //         Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Padding(
            //               padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            //               child: Row(
            //                 children: [
            //                   CircleAvatar(
            //                     radius: 30,
            //                     backgroundImage: NetworkImage(post['profileUrl']),
            //                   ),
            //                   Padding(
            //                     padding: const EdgeInsets.only(left: 10),
            //                     child: Column(
            //                       crossAxisAlignment: CrossAxisAlignment.start,
            //                       children: [
            //                         Text(post['name'],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
            //                         ),
            //                         Text("cambodia .8 hour a go",style: TextStyle(fontSize: 12),)
            //                       ],
            //                     ),
            //                   ),
            //
            //                 ],
            //               ),
            //             ),
            //             IconButton(onPressed: (){},
            //               icon: Icon(Icons.more_vert),)
            //           ],
            //         ),
            //         Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             Padding(
            //               padding: const EdgeInsets.only(left: 20,top: 5,bottom: 10),
            //               child: Text("Wellcome to my FB profile!!!"),
            //             ),
            //             Column(
            //               children: [
            //                 Image.network("https://variety.com/wp-content/uploads/2025/07/superman_4752fc.png"),
            //               ],
            //             ),
            //             Padding(
            //               padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
            //               child: Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                 children: [
            //                   Row(
            //                     children: [
            //                       CircleAvatar(
            //                         radius: 9,
            //                         backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWEPMiQFkIsY6CQ7zZTIMpwD_bNrRyE76dXA&s"),
            //                       ), CircleAvatar(
            //                         radius: 9,
            //                         backgroundImage: NetworkImage("https://mir-s3-cdn-cf.behance.net/project_modules/hd_webp/108089180721037.650fb50bd637a.png"),
            //                       ),
            //                       CircleAvatar(
            //                         radius: 9,
            //                         backgroundImage: NetworkImage("https://image.winudf.com/v2/image1/bmV0LndsbHBwci5ib3lzX2FuaW1lX3Byb2ZpbGVfcGljdHVyZXNfc2NyZWVuXzBfMTY3MjE3MzQ4Nl8wNDM/screen-0.jpg?fakeurl=1&type=.jpg"),
            //                       ),
            //                       Padding(
            //                         padding: const EdgeInsets.only(left: 10),
            //                         child: Text("127",style: TextStyle(fontWeight: FontWeight.normal),),
            //                       ),
            //                     ],
            //
            //                   ),
            //                   Row(
            //                     children: [
            //                       Text("52 comments  . 30 repostS",style: TextStyle(fontSize: 10),),
            //                     ],
            //                   )
            //
            //                 ],
            //               ),
            //             ),
            //             Divider(),
            //             Row(
            //               mainAxisAlignment: MainAxisAlignment.spaceAround,
            //               children: [
            //                 IconButton(onPressed: (){},icon: Icon(Icons.favorite_outlined)),
            //                 IconButton(onPressed: (){},icon: Icon(Icons.comment_bank_outlined)),
            //                 IconButton(onPressed: (){},icon: Icon(Icons.share)),
            //                 IconButton(onPressed: (){},icon: Icon(Icons.send)),
            //               ],
            //             )
            //           ],
            //         )
            //       ],
            //     ),
            //   ),
            // ),

          ],
        ),
      ),
    );

  }
}
