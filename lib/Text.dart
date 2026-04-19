import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:open_filex/open_filex.dart';

class FilesText {

  newFile(String filename, String note) async {
    final File file = File('/storage/emulated/0/Documents/' + filename + ".txt");
    var statue = await Permission.storage.status;
    if (!statue.isGranted) {
      await Permission.storage.request();
    }
    await file.writeAsString(note + "\n", mode: FileMode.append);
  }

  savetext(File file, String note) async {
    var statue = await Permission.storage.status;
    if (!statue.isGranted) {
      await Permission.storage.request();
    }
    await file.writeAsString(note + "\n", mode: FileMode.append);
  }

  openfile(String path) {
    OpenFilex.open(path);
  }
}