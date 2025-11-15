import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/constants.dart';
import 'package:fruit_dashboard/core/services/cloudinary_service.dart';
import 'package:fruit_dashboard/core/utils/app_colors.dart';
import 'package:fruit_dashboard/core/widgets/custom_button.dart';
import 'package:fruit_dashboard/core/widgets/custom_text_form_field.dart';
import 'package:fruit_dashboard/feature/add_product/data/models/product_model.dart';
import 'package:fruit_dashboard/feature/add_product/data/models/review_model.dart';
import 'package:fruit_dashboard/feature/add_product/domain/entities/product_entity.dart';
import 'package:fruit_dashboard/feature/add_product/domain/entities/review_entity.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/cubit/add_product/add_product_cubit.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/image_field.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/is_feautred_check_box.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/is_organic_check_box.dart';

class AddProductViewBody extends StatefulWidget {
  const AddProductViewBody({super.key});

  @override
  State<AddProductViewBody> createState() => _AddProductViewBodyState();
}

class _AddProductViewBodyState extends State<AddProductViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  late String name, code, description;
  late num price, expirationsMonths, numberOfCalories, unitAmount;
  bool isFeatured = false;
  bool isOrganic = false;

  File? image;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
          child: Column(
            children: [
              CustomTextFormField(
                onSaved: (value) {
                  name = value!;
                },
                hintText: 'Product Name',
                textInputType: TextInputType.text,
              ),
              SizedBox(height: 16),

              CustomTextFormField(
                onSaved: (value) {
                  price = num.parse(value!);
                },
                hintText: 'Product Price',
                textInputType: TextInputType.number,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                onSaved: (value) {
                  expirationsMonths = num.parse(value!);
                },
                hintText: 'Expirations Months',
                textInputType: TextInputType.number,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                onSaved: (value) {
                  numberOfCalories = num.parse(value!);
                },
                hintText: 'Number Of Calories',
                textInputType: TextInputType.number,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                onSaved: (value) {
                  unitAmount = num.parse(value!);
                },
                hintText: 'Unit Amount',
                textInputType: TextInputType.number,
              ),
              SizedBox(height: 16),
              // what is the product code ?
              // I will use it to identify the product in the database and to make sure that there are no duplicate products
              CustomTextFormField(
                onSaved: (value) {
                  code = value!;
                },
                hintText: 'Product Code',
                textInputType: TextInputType.text,
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                onSaved: (value) {
                  description = value!.toLowerCase();
                },
                maxLines: 5,
                hintText: 'Product Description',
                textInputType: TextInputType.text,
              ),
              SizedBox(height: 20),
              IsFeautredCheckBox(
                text: 'Is Featured Item ?',
                onChanged: (bool value) {
                  isFeatured = value;
                },
              ),
              SizedBox(height: 30),
              IsOrganicCheckBox(
                text: 'Is Product Organic ?',
                onChanged: (bool value) {
                  isFeatured = value;
                },
              ),
              SizedBox(height: 30),

              ImageField(
                onFileChanged: (image) {
                  this.image = image;
                },
              ),
              SizedBox(height: 30),
              CustomButton(
                color: AppColors.primaryColor,
                text: 'Add Product',
                onPressed: () {
                  if (image != null) {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      ProductEntity input = ProductEntity(
                        name: name,
                        code: code,
                        description: description,
                        price: price,
                        image: image! ,
                        isFeatured: isFeatured,
                        expirationsMonths: expirationsMonths.toInt(),
                        numberOfCalories: numberOfCalories.toInt(),
                        unitAmount: unitAmount.toInt(),
                        isOrganic: isOrganic,
                        reviews: [
                        ReviewEntity(
                            name: 'Shehab',
                            image:'https://images.pexels.com/photos/635705/pexels-photo-635705.jpeg',
                            ratting: 3.4,
                            date: DateTime.now().toIso8601String(),
                            reviewDescription: 'Nice product',
                          )
                        ],
                      );
                      context.read<AddProductCubit>().addProduct(input);
                    } else {
                      _autovalidateMode = AutovalidateMode.always;
                      setState(() {});
                    }
                  } else {
                    showError(context);
                  }
                },

                ///////////////////////////////
                // onPressed: () async {
                //   if (image != null) {
                //     if (_formKey.currentState!.validate()) {
                //       _formKey.currentState!.save();

                //       // ✅ أولاً نرفع الصورة إلى Cloudinary
                //       final cloudService = CloudinaryService(
                //         cloudName: 'dmi08rsft',
                //         uploadPreset: 'unsigned_preset',
                //       );

                //       // نرفع الصورة اللي اختارها المستخدم
                //       String imageUrl = await cloudService.uploadFile(
                //         image!,
                //         'products',
                //       );

                //       print('📸 رابط الصورة من Cloudinary: $imageUrl');

                //       // ✅ ثانياً نجهز البيانات ونرسلها لـ Cubit
                //       AddProductInputModel input = AddProductInputModel(
                //         name: name,
                //         code: code,
                //         description: description,
                //         price: price,
                //         image: image!, // الملف نفسه
                //         isFeatured: isFeatured,
                //         imageUrl:
                //             imageUrl, // 🔥 رابط الصورة الحقيقي من Cloudinary
                //       );

                //       context.read<AddProductCubit>().addProduct(input);
                //     } else {
                //       _autovalidateMode = AutovalidateMode.always;
                //       setState(() {});
                //     }
                //   } else {
                //     showError(context);
                //   }
                // },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void showError(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('please select an image')));
  }
}
