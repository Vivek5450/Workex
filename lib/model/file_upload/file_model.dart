import 'package:flutter/foundation.dart';

class FileModel {
  FileModel({
    required this.filePath,
    required this.fileName,
    this.keyNameToUpload,
    this.fileBytes
  });

  String? filePath;
  String? fileName;
  String? keyNameToUpload;
  Uint8List? fileBytes;
}