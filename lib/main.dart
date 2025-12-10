import 'package:flutter/material.dart';
class Listt{
  final String title;
  final String subtital;
  final IconData icon;
  Listt(this.title,this.subtital,this.icon);}
void main() {
  runApp(MyApp());}
class MyApp extends StatelessWidget {
   MyApp({super.key});
   final List<Listt> lists = [
    Listt('item1','this is a disciption item1',Icons.home),
    Listt('item2','this is a disciption item2',Icons.star),
    Listt('item3','this is a disciption item3',Icons.settings),
     Listt('item4','this is a disciption item4',Icons.person),];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection:TextDirection.rtl,
        child:Scaffold(
          appBar: AppBar(title: Text('My List'),
            backgroundColor: Colors.blueGrey,
          centerTitle: false,),
        body:ListView.builder(
          itemCount: lists.length,
            itemBuilder:(context,index){
            return ListTile(
              leading: Icon(lists[index].icon),
              title: Text(lists[index].title),
              subtitle: Text(lists[index].subtital),
              onTap: (){print(lists[index].title);
              },
            );
            }
      ),
      ),
      ),
    );
  }
}


