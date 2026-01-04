import 'package:flutter/material.dart';

class Story {
  final String name;
  final String profileUrl;
  Story({required this.name,required this.profileUrl});
}

// {'name': 'boty chhel',
// 'profileUrl': 'https://media.craiyon.com/2025-04-07/oSJFevK7QcWmpG_MkV8Tjg.webp'
// },
// {'name': 'heng',
// 'profileUrl': 'https://krita-artists.org/uploads/default/original/3X/c/f/cfc4990e32f31acd695481944f2163e96ff7c6ba.jpeg'
// },
// {'name': 'dana',
// 'profileUrl': 'https://i.pinimg.com/236x/2f/47/9e/2f479e7ad97f3c420dcb775b81111691.jpg'
// },
// {'name': 'vitu',
// 'profileUrl': 'https://i.pinimg.com/474x/0f/04/ac/0f04ac135a8d6db96514bd97261c1c97.jpg'
// },
List<Story> _lstProfile = [
  Story(
    name : "dara",
    profileUrl: "https://media.craiyon.com/2025-04-07/oSJFevK7QcWmpG_MkV8Tjg.webp"
  ),
  Story(
      name : "bora",
      profileUrl: "https://krita-artists.org/uploads/default/original/3X/c/f/cfc4990e32f31acd695481944f2163e96ff7c6ba.jpeg"
  ),
  Story(
      name : "nana",
      profileUrl: "https://i.pinimg.com/236x/2f/47/9e/2f479e7ad97f3c420dcb775b81111691.jpg"
  ),
  Story(
      name : "ling",
      profileUrl: "https://i.pinimg.com/474x/0f/04/ac/0f04ac135a8d6db96514bd97261c1c97.jpg"
  )

];
class NewFeedScreen extends StatelessWidget {
  const NewFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Facebook",style: TextStyle(color: Colors.blue,
            fontWeight: FontWeight.bold),),
        actions: [
          IconButton(onPressed: (){},icon: Icon(Icons.notifications),),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // strory section
            Container(
              color: Colors.white,
              child: SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: _lstProfile.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context,index){
                    final story = _lstProfile[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 20,left: 20,top: 20),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(story.profileUrl),
                          ),
                          Text(story.name),
                        ],
                      ),
                    );
                  }
                  ),
      
                    ),
            ),
            //end story section
      
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      child: Row(
      
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s"),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Boty chhel",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                              Text("cambodia"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(onPressed: (){},
                      icon: Icon(Icons.more_vert),
                    ),
      
      
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                ),
                Image.network("https://cdn.pixabay.com/photo/2023/11/15/13/55/woman-8390124_640.jpg"),
              ],
            )
      
      
      
      
      
            //post section ex
            // Container(
            //   color: Colors.white,
            //   width: MediaQuery.of(context).size.width,
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Padding(
            //         padding: const EdgeInsets.only(right: 20,top: 10,left: 20),
            //         child: Row(
            //           children: [
            //             CircleAvatar(
            //               radius: 25,
            //               backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRbV7FJYObm2Hh1gXRJa_zsOnvX_DdbGWepQ&s"),
            //             ),
            //             Padding(
            //               padding: const EdgeInsets.symmetric(horizontal: 10),
            //               child: Padding(
            //                 padding: const EdgeInsets.only(right: 200),
            //                 child: Column(
            //                   crossAxisAlignment: CrossAxisAlignment.start,
            //                   children: [
            //                     Text("Dara",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            //                     Text("Cambodia . 8 house",style: TextStyle(fontSize: 10),),
            //
            //
            //                   ],
            //
            //
            //                 ),
            //               ),
            //             ),
            //             Container(
            //               child: Row(
            //
            //                 children: [
            //                   Icon(Icons.more_vert_outlined)
            //                 ],
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //       Padding(
            //         padding: const EdgeInsets.only(right: 20,left: 20,top: 20,bottom: 10),
            //         child: Column(
            //           children: [
            //             Text("Hello guy!w!!",style: TextStyle(fontSize: 15),)
            //           ],
            //         ),
            //       ),
            //       Image.network("https://a.storyblok.com/f/178900/960x540/9a75be9716/solo-leveling-episode-23.jpg/m/filters:quality(95)format(webp)"),
            //       Padding(
            //         padding: const EdgeInsets.only(left: 20,right:20,top: 20),
            //         child: Container(
            //           width: MediaQuery.of(context).size.width,
            //           child: Row(
            //             children: [
            //               CircleAvatar(
            //                 radius: 10,
            //                 backgroundImage: NetworkImage("https://i.pinimg.com/736x/2f/53/30/2f533018fa4725ec75a26c1fab07cb8a.jpg"),
            //               ),
            //               CircleAvatar(
            //                 radius: 10,
            //                 backgroundImage: NetworkImage("https://i.pinimg.com/736x/2f/53/30/2f533018fa4725ec75a26c1fab07cb8a.jpg"),
            //               ),
            //               CircleAvatar(
            //                 radius: 10,
            //                 backgroundImage: NetworkImage("https://i.pinimg.com/736x/2f/53/30/2f533018fa4725ec75a26c1fab07cb8a.jpg"),
            //               ),
            //               Text("127"),
            //               Padding(
            //                 padding: const EdgeInsets.only(left: 160),
            //                 child: Row(
            //
            //                   children: [
            //                     Text("20 comment . 30 repost"),
            //
            //                     ],
            //                 ),
            //               )
            //
            //
            //             ],
            //
            //
            //             )
            //
            //
            //           ),
            //         ),
            //     ],
            //
            //
            //   ),
            // )
        ],
      
      
        ),
      ),
    );
}
}
