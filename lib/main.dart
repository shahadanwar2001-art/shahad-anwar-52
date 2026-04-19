import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a blue toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Homepage(),
    );
  }
}
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  Future<void> _pickAndImportExcel() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
      );
      if (result == null || result.files.isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('لم يتم اختيار أي ملف'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final pickedFile = result.files.single;
      final filePath = pickedFile.path!;
      final fileName = pickedFile.name;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم اختيار الملف: $fileName'),
          backgroundColor: Colors.green,
        ),
      );

      print(' تم اختيار الملف: $fileName');
      print(' المسار: $filePath');

      final file = File(filePath);
      final bytes = await file.readAsBytes();
      final excel = Excel.decodeBytes(bytes);

      final sheet =
          excel.tables['Sheet1'] ?? excel.tables.values.first;

      print(' اسم الصفحة: ${sheet?.sheetName}');
      print(' عدد الصفوف داخل الصفحة: ${sheet?.rows.length}');

      for (int rowIndex = 0; rowIndex < sheet!.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        final rowValues = row.map((cell) => cell?.value).toList();
        print('Row $rowIndex => $rowValues');
      }



    } catch (e, stack) {
      print(' خطأ أثناء الاستيراد: $e');
      print(stack);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('حدث خطأ أثناء استيراد الملف'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text('استيراد ملف'),
      ),
      body: Column(
        children: [
          Text('استيرد'),
          ElevatedButton(onPressed: (){
            _pickAndImportExcel();
          },
              child: Text('استيراد'))
        ],
      ),
    )

    ;

  }
}