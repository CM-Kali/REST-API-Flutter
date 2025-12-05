import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'Models/PostModel.dart';

class page2 extends StatefulWidget {
  const page2({super.key});

  @override
  State<page2> createState() => _page2State();
}

class _page2State extends State<page2> {


  List<PostModel> postlist=[];
  Future<List<PostModel>> GetApi() async{
   final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
   var data = jsonDecode(response.body.toString());
   if(response.statusCode==200){
     for(Map i in data){
       postlist.add(PostModel.fromJson(i));
     }
     return postlist;
   }
   else{
     return postlist;
   }
    
  }
  @override
  Widget build(BuildContext context) {
      return Expanded(
        child: Column(
          children: [
          FutureBuilder(future: GetApi(), builder:(context,snapshot){
            if(!snapshot.hasData){
              return Text("Loading");
            }
            else{
              return ListView.builder(
                  itemCount: postlist.length,
                  itemBuilder: (context,index){
                return Column(
                  children: [
                    Text("Title",style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),),
                    Text(postlist[index].title.toString()),
                    Text("Body",style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),),
                    Text(postlist[index].body.toString())
                  ],
                );
              });
            }
          }

          )
            
          ],
        ),
      );
  }
}
