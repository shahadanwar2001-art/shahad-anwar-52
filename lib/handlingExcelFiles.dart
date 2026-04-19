import 'dart:io';
import 'package:excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' ;



class Excelfiles {

  createexcelfile(List<String> bookinfo,String fileName) async{

    var excel = Excel.createExcel();
    Sheet sheetObject = excel[fileName];
    // var cell = sheetObject.cell(CellIndex.indexByString("A7"));
    // cell.value = 765; // dynamic values support provided;
    List<String> data = ["اسم الكتاب","الكاتب", "السعر"];
    sheetObject.appendRow(data.cast<CellValue?>());
    sheetObject.appendRow(bookinfo.cast<CellValue?>());
   await saveExcel(excel,fileName);
  }



  saveExcel(Excel excel, String fileName) async {
    //request for storage permission
    var s=   await Permission.storage.status;
    if(! s.isGranted){
      var res = await Permission.storage.request();}


    var fileBytes = await excel.save();
    //var directory = await getApplicationDocumentsDirectory();

    File(join("/storage/emulated/0/Documents${fileName}.xlsx"))
      ..createSync(recursive: true)
      ..writeAsBytesSync(fileBytes!);
    //"/storage/emulated/0/Download/"  download folder address
    //excel2.xlsx is the file name "feel free to change the file name to anything you want"



  }
}