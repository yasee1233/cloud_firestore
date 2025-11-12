import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Showdata extends StatefulWidget {
  const Showdata({super.key});

  @override
  State<Showdata> createState() => _ShowdataState();
}

class _ShowdataState extends State<Showdata> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Show Data Page"),
        centerTitle: true,
      ),
      body: StreamBuilder(stream: FirebaseFirestore.instance.collection("Users").snapshots(), builder: (context ,snapshot){
          if(snapshot.connectionState == ConnectionState.active){
            if(snapshot.hasData){
            return ListView.builder(itemBuilder: (context,index){
              return ListTile(
                leading: CircleAvatar(
                  child: Text("${index+1}"),
                ),
                title: Text("${snapshot.data!.docs[index]["title"]}"),
                subtitle: Text("${snapshot.data!.docs[index]["description"]}"),
              );
            },itemCount: snapshot.data!.docs.length,);
            }
            else if(snapshot.hasError)
            {
              return Center(child: Text("${snapshot.error}"),);
            }
            else{
              return Center(child: Text("No data found"),);
            }
          }else{
            return Center(child: CircularProgressIndicator(),);
          }
      }, ),
    );
  }
}