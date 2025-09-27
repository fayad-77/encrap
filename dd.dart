import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';

class asd extends StatelessWidget {
  const asd({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Directionality(textDirection: TextDirection.rtl, child: cryp()),
    );
  }
}

class cryp extends StatelessWidget {
  cryp({super.key});
  TextEditingController mousa=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("تشفير", style: TextStyle(fontSize: 30)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          spacing: 15,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: SizedBox(
                    child: TextFormField(
                      keyboardType: TextInputType.name,
                      inputFormatters: [
                        FilteringTextInputFormatter(
                          RegExp('[A-Za-z]'),
                          allow: true,
                        ),
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        prefixText: "ادخل الاسم الاول",
                        labelText: "الاسم الاول",
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 150,
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        prefixText: "ادخل الاسم الثاني",
                        labelText: "الاسم الثاني",
                      ),
                    ),
                  ),
                ),
              ],
            ),
            TextFormField(
              controller: mousa,

              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixText: "ادخل كلمة المرور",
                labelText: "كلمة المرور",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.remove_red_eye),
              ),
            ),
            SizedBox(
              height: 80,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                scrollDirection: Axis.horizontal,
                itemBuilder: (c, index) {
                  return Container(
                    height: 60,
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.blue,
                    ),
                    child: Text(
                      "SHA-1",
                      style: TextStyle(fontSize: 25, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: MaterialButton(
                color: Colors.blue,
                highlightColor: Colors.red,
                splashColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                onPressed: () {
                  var myValue=utf8.encode(mousa.text);
                  var myhash=sha1.convert(myValue);
                  Navigator.push(context, MaterialPageRoute(builder: (contect)=>viwHash(myhash: myhash.toString())));
                },
                child: Text("تشفير", style: TextStyle(fontSize: 25)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class viwHash extends StatelessWidget {
  const viwHash({super.key,required this.myhash});
  final String myhash;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("المشفر"),),
      body: Center(child: Text(myhash),),
    );
  }
}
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


