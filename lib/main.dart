import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection:TextDirection.rtl,
        child: Scaffold(
        appBar: AppBar(title: Text('SingleChildScrollView'),
         centerTitle: true,
        backgroundColor: Colors.blueGrey,),
        body:SingleChildScrollView(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                SizedBox(height: 10,),
                for(int i =0;i<50;i++)
                  Row(
                    children: [
                      for(int i =0;i<20;i++)
                        Text('shahad ${i}',style: TextStyle(fontSize: 16),),
                      SizedBox(width: 10,)
                    ],
                  )
              ],
            ),
          ),
        )
        ),


      ),


    );
  }
}
