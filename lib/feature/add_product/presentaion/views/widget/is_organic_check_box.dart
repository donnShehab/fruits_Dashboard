import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/utils/app_text_styles.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/custom_check_box.dart';

class IsOrganicCheckBox extends StatefulWidget {
  const IsOrganicCheckBox({
    super.key,
    required this.onChanged,
    required this.text,
  });
  // هذا الكود ينشئ ويدجت يحتوي على مربع اختيار للشروط والأحكام
  final String text;

  final ValueChanged<bool>
  onChanged; // هذا المتغير يستخدم لنقل حالة مربع الاختيار
  @override
  State<IsOrganicCheckBox> createState() => _IsOrganicCheckBoxState();
}

class _IsOrganicCheckBoxState extends State<IsOrganicCheckBox> {
  bool isOrganic = false;

  // هذا المتغير يستخدم لتخزين حالة قبول الشروط والأحكام
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(2, 0),
      child: Row(
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: widget.text,
                    style: TextStyles.semiBold13.copyWith(
                      color: Color(0xff949D9E),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ),
          SizedBox(width: 16),
          // SizedBox(
          //   width:
          //       MediaQuery.sizeOf(context).width -
          //       (kHorizintalPadding * 4) -
          //       50,
          CustomCheckBox(
            // هذا الويدجت يمثل مربع اختيار
            onChecked: (value) {
              isOrganic = value;

              widget.onChanged(value);

              setState(() {});
            },
            isChecked: isOrganic,
          ),
        ],
      ),
    );
  }
}
