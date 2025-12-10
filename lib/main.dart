import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  TextEditingController _controller = TextEditingController();
  TextEditingController _controller1 = TextEditingController();
  void _login (){
    setState(() {
      _controller1.text = _controller.text;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection: TextDirection.rtl,
          child:Scaffold(
            appBar: AppBar(title: Text('TextField'),
            backgroundColor: Colors.blueGrey,),
            body:Column(
              children: [
                SizedBox(height: 20,),
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                      labelText: 'Enter your name',labelStyle:
                  TextStyle(color: Colors.black,fontSize: 20),
                      hintText: 'your name',
                      filled: true,
                      fillColor:Colors.white24,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25.0)
                      )
                  ),
                ),
                SizedBox(height: 30,),
                TextField(
                  controller: _controller1,
                  decoration: InputDecoration(
                      labelText:' the Name',labelStyle:
                  TextStyle(color: Colors.black,fontSize: 20),
                      filled: true,
                      fillColor:Colors.white24,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25.0)
                      )
                  ),
                  readOnly: true,

                ),
                SizedBox(height: 20,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white24,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: (){
                      _login();
                    },
                    child: Text('submit',style:TextStyle(fontSize: 20,color:Colors.black ),)
                ),
              ],

            ) ,
          )),


    );
  }
}


