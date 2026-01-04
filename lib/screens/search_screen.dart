import 'dart:convert';

import 'package:flutter/material.dart';

List<Map<String,dynamic>> _lstProfile = [
{'name': "boty chhel",
'profileUrl': "https://media.craiyon.com/2025-04-07/oSJFevK7QcWmpG_MkV8Tjg.webp"
},
  {'name': "boty chhel",
    'profileUrl': "https://media.craiyon.com/2025-04-07/oSJFevK7QcWmpG_MkV8Tjg.webp"
  },
  {'name': "boty chhel",
    'profileUrl': "https://media.craiyon.com/2025-04-07/oSJFevK7QcWmpG_MkV8Tjg.webp"
  },
];

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40,horizontal: 20),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
            hintText: "Search",
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                ),

              ),
              SizedBox(
                height: 20,
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Recent Searches"),
                      SizedBox(
                        height: 10,
                      ),
                     for(int i=0;i<5;i++)
                       Padding(
                         padding: const EdgeInsets.only(bottom: 20),
                         child: Row(
                           children: [
                             CircleAvatar(
                               backgroundImage: NetworkImage('https://i.pinimg.com/236x/2f/47/9e/2f479e7ad97f3c420dcb775b81111691.jpg'),

                             ),
                             SizedBox(
                               width: 10,
                             ),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text("Boty chhel",style: TextStyle(fontWeight: FontWeight.bold),),
                                 Text("@james")
                                 
                               ],
                             )
                           ],
                         ),
                       ),
                      TextButton(onPressed: (){},child: 
                        Text("See More"),)

                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      )
    );
  }
}