import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: asd(),
      ),
    );
  }
}
class asd extends StatelessWidget {
  const asd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.red,
        leading: Icon(Icons.person),
        title: Text("التشفير",style: TextStyle(fontSize: 20),),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Container(
                alignment: Alignment.center,
                width: 150,
                height: 150,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                color: Colors.blue,
                child: Text("لاسم الاول",style: TextStyle(fontSize: 20,color: Colors.white),),
              ),
              Container(
                alignment: Alignment.center,
                width: 150,
                height: 150,
                color: Colors.black,
                child: Text("الاسم الاول",style: TextStyle(fontSize: 20,color: Colors.white),),
              )
            ],
          )
        ],
      )

    );
  }
}
