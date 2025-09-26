import 'package:flutter/material.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: CryptoInfo(),
      ),
    );
  }
}

class CryptoInfo extends StatelessWidget {
  const CryptoInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          "تشفير المعلومات",
          style: TextStyle(color: Colors.black45, fontSize: 30),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.0),

        child: Column(

          spacing: 15,


          children: [



            Row(
              spacing: 50,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    // color: Colors.blue,
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "الاسم الاول",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "لاسم الثاني",
                        style: TextStyle(fontSize: 20),
                      ),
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
              height: 80,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                itemBuilder: (c, index) {
                  return Padding(
                    padding: EdgeInsets.all(5),
                    child: Container(
                      width: 100,
                      height: 60,

                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      alignment: Alignment.center,
                      child: Text("SH-1", style: TextStyle(fontSize: 15)),
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
