import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
  const asd({super.key});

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
        child: Column(spacing: 15,
          children: [
            Row(
              spacing: 70,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    alignment: Alignment.center,
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Text(
                      "لاسم الاول",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    alignment: Alignment.center,
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Text(
                      "الاسم الاول",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            TextFormField(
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
            // height: 80,
            // child: ListView.builder(
            //   shrinkWrap: true,
            //   itemCount: 3,
            //   scrollDirection: Axis.horizontal,
            //   itemBuilder: (c, index) {
            //     return Padding(
            //       padding: EdgeInsets.all(5),
            //       child: Container(
            //         width: 100,
            //         height: 60,
            //
            //         decoration: BoxDecoration(
            //           color: Colors.blue,
            //           borderRadius: BorderRadius.circular(15),
            //         ),
            //         alignment: Alignment.center,
            //         child: Text("SH-1", style: TextStyle(fontSize: 15)),
            //       ),
            //     );
            //   },
            // ),
          ),
          ],
        ),
      ),
    );
  }
}
