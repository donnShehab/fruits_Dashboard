// import 'dart:io';
// import 'package:cloudinary_public/cloudinary_public.dart';
// import 'storage_service.dart';

// class CloudinaryService implements StorageService {
//   final CloudinaryPublic cloudinary;

//   CloudinaryService({required String cloudName, required String uploadPreset})
//     : cloudinary = CloudinaryPublic(cloudName, uploadPreset, cache: false);
// @override
//   Future<String> uploadFile(File file, String path) async {
//     try {
//       // نرفع الصورة إلى Cloudinary
//       CloudinaryResponse response = await cloudinary.uploadFile(
//         CloudinaryFile.fromFile(
//           file.path,
//           folder: path, // مثلاً: 'products' أو أي اسم مجلد بدك إياه
//         ),
//       );

//       print('✅ تم رفع الصورة بنجاح');
//       print('🌐 رابط الصورة: ${response.secureUrl}');

//       // نرجع رابط الصورة حتى نستخدمه لاحقًا
//       return response.secureUrl;
//     } on CloudinaryException catch (e) {
//       print('❌ خطأ أثناء الرفع: ${e.message}');
//       throw Exception('فشل رفع الصورة: ${e.message}');
//     }
//   }

// }
