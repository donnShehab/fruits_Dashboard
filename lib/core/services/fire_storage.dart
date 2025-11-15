import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:path/path.dart' as b;

class FireStorage implements StorageService {
  final storageReference = FirebaseStorage.instance.ref();
  @override
  Future<String> uploadFile(File file, String path) async {
    String fileName = b.basename(file.path);
    String extensionNamemn = b.basename(file.path);
    Reference ref = storageReference.child('$path/$fileName.$extensionNamemn');
    var fileReferance = storageReference.child(
      '$path/$fileName.$extensionNamemn',
    );
    await fileReferance.putFile(file);
    var imageUrl = fileReferance.getDownloadURL();
    return imageUrl;
  }
}
