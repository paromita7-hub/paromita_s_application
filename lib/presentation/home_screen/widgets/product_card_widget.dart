import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/product_item_model.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductItemModel product;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;

  const ProductCardWidget({
    Key? key,
    required this.product,
    this.onTap,
    this.onWishlistTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 159.h,
        margin: EdgeInsets.only(right: 16.h),
        decoration: BoxDecoration(
          color: appTheme.colorFFF4F4,
          borderRadius: BorderRadius.circular(8.h),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CustomImageView(
                  imagePath: product.image ?? '',
                  height: 220.h,
                  width: 159.h,
                  fit: BoxFit.cover,
                  radius: BorderRadius.only(
                    topLeft: Radius.circular(8.h),
                    topRight: Radius.circular(8.h),
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.h,
                  child: GestureDetector(
                    onTap: onWishlistTap,
                    child: Container(
                      width: 24.h,
                      height: 24.h,
                      child: CustomImageView(
                        imagePath: product.wishlistIcon ?? '',
                        height: 24.h,
                        width: 24.h,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title ?? '',
                    style: TextStyleHelper.instance.body12Medium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (product.price != null) SizedBox(height: 4.h),
                  if (product.price != null)
                    product.originalPrice != null
                        ? Row(
                            children: [
                              Text(
                                product.price ?? '',
                                style: TextStyleHelper.instance.body12Bold,
                              ),
                              SizedBox(width: 8.h),
                              Text(
                                product.originalPrice ?? '',
                                style: TextStyleHelper.instance.body12Medium
                                    .copyWith(
                                        decoration: TextDecoration.lineThrough),
                              ),
                            ],
                          )
                        : Text(
                            product.price ?? '',
                            style: TextStyleHelper.instance.body12Bold,
                          ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
