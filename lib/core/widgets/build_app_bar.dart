import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/utils/app_colors.dart';

PreferredSizeWidget buildAppBar(String title) {
  return AppBar(
    backgroundColor: AppColors.backgroundColor,
    surfaceTintColor: AppColors.backgroundColor,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    iconTheme: const IconThemeData(color: AppColors.textPrimary),
    title: Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 24,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}
