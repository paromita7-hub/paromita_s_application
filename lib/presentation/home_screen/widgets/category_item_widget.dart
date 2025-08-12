import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/category_item_model.dart';

class CategoryItemWidget extends StatelessWidget {
  final CategoryItemModel categoryItem;
  final VoidCallback? onTap;

  const CategoryItemWidget({
    Key? key,
    required this.categoryItem,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 16.h),
        child: Column(
          children: [
            CustomImageView(
              imagePath: categoryItem.image ?? '',
              height: 56.h,
              width: 56.h,
              fit: BoxFit.cover,
              radius: BorderRadius.circular(28.h),
            ),
            SizedBox(height: 8.h),
            Text(
              categoryItem.title ?? '',
              style: TextStyleHelper.instance.body12Medium,
            ),
          ],
        ),
      ),
    );
  }
}
