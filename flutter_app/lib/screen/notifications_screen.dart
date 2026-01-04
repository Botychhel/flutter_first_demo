import 'package:flutter/material.dart';


class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Notification"),
        ),
        body: SafeArea(
            child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 10),
                child: Column(
                    children: [
                      NotificationRow(
                        title: "botychhel",
                        subTile: "noprobroblem",
                        profile: "https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg",
                        icon: Icons.share,
                      ),
                      NotificationRow(
                        title: "botychhel",
                        subTile: "noprobroblem",
                        profile: "https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg",
                        icon: Icons.share,
                      ),
                      NotificationRow(
                        title: "botychhel",
                        subTile: "noprobroblem",
                        profile: "https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg",
                        icon: Icons.share,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(onPressed: (){},
                          child: Text("Make As Read"),),
                          MaterialButton(
                            color: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            onPressed: (){},
                          child: Text("See More"),)
                        ],
                      )
                    ]
                )
            )
        )
    );
  }
}


  class NotificationRow extends StatelessWidget{
    const NotificationRow({

  super.key,
      required this.title,
      required this.subTile,
      required this.profile,
      required this.icon,

    });

  final String title;
  final String subTile;
  final String profile;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(profile),
                          ),
                          Container(
                            padding: EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white
                              ),
                              child: Icon(icon,color: Colors.blue,))
                        ],
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,style: TextStyle(fontWeight: FontWeight.bold),),
                          Text(subTile,style: TextStyle(color: Colors.grey),)
                        ],

                      )
                    ],
                  ),
                ),
              );

  }
  }


