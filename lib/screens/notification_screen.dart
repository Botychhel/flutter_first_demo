import 'package:flutter/material.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notification"),
      ),
      body: Column(
        children: [
          NotificationRow(
            title: "Chhel,dara,bona and 45 others liked your post",
            subTitle: "20 minutes a go",
            profile: "https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg",
            icon: Icons.share
          ),
          NotificationRow(
              title: "Chhel,dara,bona and 45 others liked your post",
              subTitle: "20 minutes a go",
              profile: "https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg",
              icon: Icons.favorite_outlined,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(onPressed: (){},
                child: Text("Mask as read"),
              ),
              MaterialButton(
                color: Colors.deepPurple,
                  textColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0)

                  ),
                  onPressed: (){},child:
                  Text("See all")),
            ],
          )
        ],
      ),
    );
  }
}
  class NotificationRow extends StatelessWidget{
    const NotificationRow({
    super.key,
      required this.title,
    required this.subTitle,
      required this.profile,
      required this.icon,
  });

    final String title;
    final String subTitle;
    final String profile;
    final IconData icon;


  @override
  Widget build(BuildContext context) {
    return Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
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
                        color: Colors.white,
                        shape:BoxShape.circle

                      ),
                        child: Icon(icon,color: Colors.blue,)),
                  ],

                ),
                SizedBox(
                  width: 10,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,style: TextStyle(fontWeight: FontWeight.bold),),
                      Text(subTitle,style: TextStyle(color: Colors.grey),)
                    ],
                  ),
                )
              ],
            ),
          ),
        );

         }



  }

