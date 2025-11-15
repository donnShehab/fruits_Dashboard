// import 'dart:io';

// import 'package:fruit_dashboard/core/services/fire_storage.dart';

// abstract class StorageService  {
//   Future<String> uploadFile(File file, String path);
// }
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// ترفع الملف (صورة مثلاً) إلى Firebase Storage
  /// [file] هو الصورة اللي اخترتها من الجهاز
  /// [path] هو اسم المجلد داخل Firebase (مثل "product_images/")
  Future<String> uploadFile(File file, String path) async {
    try {
      // 1️⃣ إنشاء مرجع للمسار داخل Firebase Storage
      final Reference ref = _storage
          .ref()
          .child(path) // المجلد الرئيسي مثل "product_images/"
          .child(DateTime.now().millisecondsSinceEpoch.toString());
      // اسم الملف يكون timestamp لتجنّب التكرار

      // 2️⃣ رفع الصورة
      final UploadTask uploadTask = ref.putFile(file);

      // 3️⃣ ننتظر انتهاء عملية الرفع
      final TaskSnapshot snapshot = await uploadTask.whenComplete(() {});

      // 4️⃣ الحصول على رابط التحميل (URL)
      final String downloadUrl = await snapshot.ref.getDownloadURL();

      print('✅ Upload successful, URL: $downloadUrl');

      return downloadUrl; // نرجع الرابط
    } catch (e) {
      print('❌ Upload failed: $e');
      throw Exception('Failed to upload image');
    }
  }
}
