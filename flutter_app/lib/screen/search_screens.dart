import 'package:flutter/material.dart';

class SearchScreens extends StatelessWidget {
  const SearchScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: Column(
          children: [
            SafeArea(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                )
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text("Recent Search"),
                    SizedBox(
                      height: 20,
                    ),
                    for(int i= 0;i<3;i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage("https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg"),
                          ),
                          SizedBox(width: 10,),
                          Column(
                            children: [
                              Text("Boty Chhel",style: TextStyle(fontWeight: FontWeight.bold),),
                              Text("@botychhel",style: TextStyle(fontSize: 10),)
                            ],
                          )
                        ],
                      ),
                    ),
                    Text("Suggestions"),
                    SizedBox(
                      height: 20,
                    ),
                    for(int i= 0;i<2;i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage("https://wallpapers.com/images/hd/aesthetic-anime-profile-pictures-act70lmrgm5gxgbk.jpg"),
                            ),
                            SizedBox(width: 10,),
                            Column(
                              children: [
                                Text("Boty Chhel",style: TextStyle(fontWeight: FontWeight.bold),),
                                Text("@botychhel",style: TextStyle(fontSize: 10),)
                              ],
                            )
                          ],
                        ),
                      ),
                    TextButton(onPressed: (){},
                    child: Text("See More"),)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
