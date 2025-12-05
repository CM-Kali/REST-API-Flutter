import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'Models/PostModel.dart';

class homepage extends StatefulWidget {
   const homepage({super.key});
 
   @override
   State<homepage> createState() => _homepageState();
 }
 
 class _homepageState extends State<homepage> {
  
  
  List<PostModel> postlist=[];
  Future<List<PostModel>> getPostApi ()async{
    final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
    var data=jsonDecode(response.body.toString());
    if(response.statusCode==200)
      {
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
     return Scaffold(
       appBar: AppBar(
         title: Text("API Restful"),
       ),
  body: Column(
    children: [
    Expanded(
      child: FutureBuilder(future: getPostApi(),
          builder:(context,snapshot){
           if(!snapshot.hasData){
             return Text("Loading");
           }
           else{
             return ListView.builder(
               itemCount: postlist.length,
               itemBuilder: (context,index){
              return Card(
                
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Title",style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),),
                      Text(postlist[index].title.toString()),
                    SizedBox(height: 5,),
                    Text("Body",style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),),
                    Text(postlist[index].body.toString())
                    ],
                  ),
                ),
              );
             },);
           }
          }, ),
    )
    ],
  ),
     );
   }
 }
 