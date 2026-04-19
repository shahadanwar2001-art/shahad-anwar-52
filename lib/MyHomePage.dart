import 'package:flutter/material.dart';
import 'handlingExcelFiles.dart';
import 'main.dart';

class MyHomePage  extends StatefulWidget {
  const MyHomePage ({super.key});
  // final String title;

  @override
  State<MyHomePage > createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage > {
  TextEditingController fileName=TextEditingController();
  TextEditingController bookName=TextEditingController();
  TextEditingController Auther=TextEditingController();
  TextEditingController Price=TextEditingController();
  Excelfiles excelObj=new Excelfiles();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //    title: Text(widget.tit),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              controller: fileName,
              decoration: InputDecoration(
                labelText: 'file Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: bookName,
              decoration: InputDecoration(
                labelText: 'Book Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: Auther,
              decoration: InputDecoration(
                labelText: 'Author',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: Price,
              decoration: InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
                //  keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final bookDetails = [
                  bookName.text,
                  Auther.text,
                  Price.text,
                ];

                excelObj.createexcelfile(bookDetails,fileName.text);
                clear();
              },
              child: const Text('create an excel file'),
            ),


          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
  @override
  void clear() {
    fileName.clear();
    bookName.clear();
    Auther.clear();
    Price.clear();

  }
}
