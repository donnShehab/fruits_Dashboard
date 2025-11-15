// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fruit_dashboard/constants.dart';

// import 'package:image_picker/image_picker.dart';
// import 'package:skeletonizer/skeletonizer.dart';

// class ImageField extends StatefulWidget {
//   const ImageField({super.key, required this.onFileChanged});
//   final ValueChanged<File> onFileChanged;

//   @override
//   State<ImageField> createState() => _ImageFieldState();
// }

// class _ImageFieldState extends State<ImageField> {
//   bool isLoading = false;
//   File? fileImage;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
//       child: Skeletonizer(
//         enabled: isLoading,
//         child: Stack(
//           children: [
//             // ✅ GestureDetector فقط على الصورة نفسها وليس على الزر
//             GestureDetector(
//               onTap: () async {
//                 // نمنع اختيار صورة أثناء التحميل
//                 if (isLoading) return;

//                 setState(() => isLoading = true);
//                 try {
//                   XFile? image = await pickImage(
//                     source: ImageSource.gallery,
//                   );
//                   if (image != null) {
//                     fileImage = File(image.path);
//                   }
//                 } catch (e) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text('حدث خطأ أثناء تحميل الصورة')),
//                   );
//                 }
//                 setState(() => isLoading = false);
//               },
//               child: Container(
//                 height: 200,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: fileImage != null
//                     ? ClipRRect(
//                         borderRadius: BorderRadius.circular(8),
//                         child: Image.file(fileImage!, fit: BoxFit.contain),
//                       )
//                     : const Icon(Icons.image_outlined, size: 180),
//               ),
//             ),

//             // ✅ زر الحذف يظهر فقط عند وجود صورة
//             if (fileImage != null)
//               Positioned(
//                 right: 8,
//                 top: 8,
//                 child: CircleAvatar(
//                   radius: 20,
//                   backgroundColor: Colors.grey.shade300,
//                   child: IconButton(
//                     icon: const Icon(Icons.close, color: Colors.black),
//                     onPressed: () {
//                       // نحذف الصورة فقط بدون فتح المكتبة من جديد
//                       setState(() {
//                         fileImage = null;
//                         isLoading = false; // نوقف أي تحميل
//                       });
//                     },
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<XFile?> pickImage({required ImageSource source}) async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fruit_dashboard/constants.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ImageField extends StatefulWidget {
  const ImageField({super.key, required this.onFileChanged});
  final ValueChanged<File?> onFileChanged;
  @override
  State<ImageField> createState() => _ImageFieldState();
}

class _ImageFieldState extends State<ImageField> {
  bool isLoading = false;
  File? fileImage;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Skeletonizer(
        enabled: isLoading,
        child: GestureDetector(
          onTap: () async {
            isLoading = true;
            setState(() {});
            try {
              await pickerImage();
            } on Exception catch (e) {
              // TODO
            }
            isLoading = false;
            setState(() {});
          },
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: kHorizintalPadding,
                ),
                child: Container(
                  // height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromRGBO(158, 158, 158, 1),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: fileImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(16),
                          child: Image.file(fileImage!, fit: BoxFit.cover),
                        )
                      : Icon(Icons.image_outlined, size: 180),
                ),
              ),
              Visibility(
                visible: fileImage != null,
                child: Positioned(
                  left: 25,
                  top: 8,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey.shade300,
                    child: IconButton(
                      onPressed: () {
                        fileImage = null;
                        widget.onFileChanged(fileImage);
                        setState(() {});
                      },
                      icon: Icon(Icons.close_outlined),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> pickerImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    fileImage = File(image!.path);
    widget.onFileChanged(fileImage!);
  }
}
