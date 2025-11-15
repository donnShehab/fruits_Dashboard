import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/utils/app_text_styles.dart';

class FilterSection extends StatelessWidget {
  const FilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){},
      child: Row(
        children: [
          Icon(Icons.filter_list),
          SizedBox(width: 14),
      
          Text('Filtter', style: TextStyles.bold23),
        ],
      ),
    );
  }
}
