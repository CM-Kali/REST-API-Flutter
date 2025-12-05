import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class example2 extends StatefulWidget {
  const example2({super.key});

  @override
  State<example2> createState() => _example2State();
}

class _example2State extends State<example2> {

  List<Photos> photoslist=[];
  Future<List<Photos>> GetPhotos() async{
    final response= await http.get(Uri.parse("https://jsonplaceholder.typicode.com/photos"));
    var data=jsonDecode(response.body.toString());
    if(response.statusCode==200){
    for(Map i in data){
      Photos photos= Photos(title: i["title"], url: i["url"],id:i["id"]);
      photoslist.add(photos);
    }
    return photoslist;
    }
    else{
    return photoslist;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Column(

        children: [
         Expanded(
           child: FutureBuilder(future: GetPhotos(),
               builder: (context,AsyncSnapshot<List<Photos>> snapshot){
                 if (snapshot.connectionState == ConnectionState.waiting) {
                   return Center(child: CircularProgressIndicator());}
               return ListView.builder(
                   itemCount: photoslist.length,
                   itemBuilder: (context,index){
                 return ListTile(
                   leading: CircleAvatar(

                     backgroundImage: NetworkImage(snapshot.data![index].url.toString()),
                   ),
                   subtitle: Text(snapshot.data![index].id.toString()),
                   title: Text(photoslist[index].title.toString()),

                 );
               });
           }),
         ),




        ],
      ),
    );
  }
}


class Photos{
  String ? title,url;
  int ?id;
  Photos({required this.title, required this.url,required this.id});
}