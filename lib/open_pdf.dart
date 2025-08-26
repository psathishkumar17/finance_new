import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

Future <void> saveandlaunch(List<int> bytes, String filename) async {
  /*String? directory = await FilePicker.platform.getDirectoryPath();

  if (directory != null) {
    final File file = File('$directory/$filename');
    if (file.existsSync()) {
      await file.delete();
    }
    await file.writeAsBytes(bytes);
  }*/

  final path = (await getExternalStorageDirectory())?.path;
  final file = File('$path/$filename');
  await file.writeAsBytes(bytes, flush: true);
  OpenFile.open('$path/$filename');
}