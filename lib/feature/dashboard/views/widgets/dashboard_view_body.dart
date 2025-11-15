import 'package:flutter/material.dart';
import 'package:fruit_dashboard/constants.dart';
import 'package:fruit_dashboard/core/helper_function/app_router.dart';
import 'package:fruit_dashboard/core/utils/app_colors.dart';
import 'package:fruit_dashboard/core/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';

class DashboardViewBody extends StatelessWidget {
  const DashboardViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomButton(
            text: 'Add Data',
            onPressed: () {
              GoRouter.of(context).push(AppRouter.addProduct);
            },

            color: AppColors.primaryColor,
          ),
          SizedBox(height: 16),
          CustomButton(
            text: 'view Order',
            onPressed: () {
              GoRouter.of(context).push(AppRouter.orderView);
            },

            color: AppColors.primaryColor,
          ),
        ],
      ),
    );
  }
}
