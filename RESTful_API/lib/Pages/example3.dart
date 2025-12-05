import 'package:flutter/material.dart';
import 'package:practice01/Models/UserModel.dart';
import 'dart:convert';
import 'package:http/http.dart'as http;
class example3 extends StatefulWidget {
  const example3({super.key});

  @override
  State<example3> createState() => _example3State();
}

class _example3State extends State<example3> {
  List<UserModel> userlist=[];
  Future<List<UserModel>> getuserapi() async{
    final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
    var data=jsonDecode(response.body.toString());
    if(response.statusCode==200){
      for(Map i in data){
        userlist.add(UserModel.fromJson(i));

      }
      return userlist;
    }
    else{
      return userlist;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Complex Json API"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(future: getuserapi(), builder: (context,AsyncSnapshot<List<UserModel>> snapshot){
              if(!snapshot.hasData){
                return CircularProgressIndicator();
              }
              else{

              return ListView.builder(
                  itemCount: userlist.length,
                  itemBuilder: (context,index){
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(

                    children: [
                      ReuseableRow(title: "Name", value: snapshot.data![index].name.toString()),
                      ReuseableRow(title: "username", value: snapshot.data![index].username.toString()),
                      ReuseableRow(title: "email", value: snapshot.data![index].email.toString()),
                      ReuseableRow(title: "Address",
                          value: snapshot.data![index].address!.city.toString()+
                          snapshot.data![index].address!.geo!.lat.toString()


                      ),


                    ],
                    ),
                  ),
                );
              });
              }
            }),
          ),

        ],
      ),
    );
  }
}
class ReuseableRow extends StatelessWidget {
  String title,value;
   ReuseableRow({super.key,required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(

      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(value),
      ],
    );
  }
}
