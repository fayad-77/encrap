import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Directionality(textDirection: TextDirection.rtl, child: asd()),
    );
  }
}

class asd extends StatelessWidget {
   asd({super.key});
TextEditingController myController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        leading: Icon(Icons.person),
        title: Text("التشفير", style: TextStyle(fontSize: 20)),
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          spacing: 15,
          children: [
            Row(
              spacing: 70,
              children: [
                Expanded(
                  child: TextFormField(
                    keyboardType: TextInputType.name,
                    inputFormatters: [
                      FilteringTextInputFormatter(
                        RegExp('[A-Za-z]'),
                        allow: true,
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: "الاسم الاول",
                      hintText: "ادخل الاسم الاول",
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "الاسم الثاني",
                      hintText: "ادخل الاسم الثاني",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            TextFormField(
              controller:// myController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                hintText: "ادخل كلمة المرو",
                labelText: " كلمة المرور",
                prefixIcon: Icon(Icons.label),
                suffixIcon: Icon(Icons.remove_red_eye),
              ),
            ),

            SizedBox(
              height: 80,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                scrollDirection: Axis.horizontal,
                itemBuilder: (c, index) {
                  return Padding(
                    padding: EdgeInsets.all(5),
                    child: Container(
                      width: 100,
                      padding: EdgeInsets.all(5),
                      margin: EdgeInsets.all(5),

                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "SH-1",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
             width: double.infinity,
             child: MaterialButton(
                onPressed: () {
                  var myValue = utf8.encode(//myController.text);
                  var myHash =  sha1.convert(myValue);
                  print("My  Hash :=>>$myHash");
                 Navigator.push(context, MaterialPageRoute(builder: (contect)=>ViewHash(myHash:myHash.toString() )));
                },
               shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                 ),
                color: Colors.blue,
                child: Text(
                  "تشفير",
                   style: TextStyle(
                    fontSize: 40,
                     fontWeight: FontWeight.bold,
                     color: Colors.white,
                  ),
                ),
               ),
             ),
          ],
        ),
      ),
    );
  }
}
 class ViewHash extends StatelessWidget {
   const ViewHash({super.key,required this.myHash});
   final String myHash;
  @override
   Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(title: Text("صفحة التشفير"),),
       body: Center(child: Text(myHash,style: TextStyle(fontSize: 50,color: Colors.red),)),
     );
  }
 }

