import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/helper_function/build_error_bar.dart';
import 'package:fruit_dashboard/core/widgets/custom_progress_hud.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/cubit/add_product/add_product_cubit.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/add_product_view_body.dart';

class AddProductViewBodyBlocBuilder extends StatelessWidget {
  const AddProductViewBodyBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddProductCubit, AddProductState>(
      listener: (context, state) {
        if (state is AddProductSuccess) {
          showBar(context, 'Product added Successfully ');
        } else if (state is AddProductFailure) {
          showBar(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is AddProductLoading,
          child: const AddProductViewBody(),
        );
      },
    );
  }
}
