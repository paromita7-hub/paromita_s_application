import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../core/utils/image_constant.dart';
import '../models/category_item_model.dart';
import '../models/home_model.dart';
import '../models/product_item_model.dart';

class HomeProvider extends ChangeNotifier {
  HomeModel homeModel = HomeModel();
  TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void initialize() {
    homeModel.categoryItems = [
      CategoryItemModel(
        image: ImageConstant.imgEllipse1,
        title: 'Hoodies',
        categoryId: 'hoodies',
      ),
      CategoryItemModel(
        image: ImageConstant.imgEllipse2,
        title: 'Shorts',
        categoryId: 'shorts',
      ),
      CategoryItemModel(
        image: ImageConstant.imgEllipse3,
        title: 'Shoes',
        categoryId: 'shoes',
      ),
      CategoryItemModel(
        image: ImageConstant.imgEllipse4,
        title: 'Bag',
        categoryId: 'bag',
      ),
      CategoryItemModel(
        image: ImageConstant.imgEllipse356x56,
        title: 'Accessories',
        categoryId: 'accessories',
      ),
    ];

    homeModel.topSellingProducts = [
      ProductItemModel(
        image: ImageConstant.imgRectangle8,
        title: "Men's Harrington Jacket",
        price: '\$148.00',
        productId: 'harrington-jacket',
        wishlistIcon: ImageConstant.imgFavicon,
        isWishlisted: false,
      ),
      ProductItemModel(
        image: ImageConstant.imgRectangle8220x159,
        title: "Max Cirro Men's Slides",
        price: '\$55.00',
        originalPrice: '\$100.97',
        productId: 'max-cirro-slides',
        wishlistIcon: ImageConstant.imgFaviconGray900,
        isWishlisted: true,
      ),
      ProductItemModel(
        image: ImageConstant.imgRectangle81,
        title: "Men's Coaches Jacket",
        price: '\$66.97',
        productId: 'coaches-jacket',
        wishlistIcon: ImageConstant.imgFavicon,
        isWishlisted: false,
      ),
    ];

    homeModel.newInProducts = [
      ProductItemModel(
        image: ImageConstant.imgRectangle82,
        title: 'Nike Unscripted',
        productId: 'nike-unscripted',
        wishlistIcon: ImageConstant.imgFavicon,
        isWishlisted: false,
      ),
      ProductItemModel(
        image: ImageConstant.imgRectangle83,
        title: 'Nike SB',
        productId: 'nike-sb',
        wishlistIcon: ImageConstant.imgFavicon,
        isWishlisted: false,
      ),
      ProductItemModel(
        image: ImageConstant.imgRectangle84,
        title: 'Nike Windrunner',
        productId: 'nike-windrunner',
        wishlistIcon: ImageConstant.imgFavicon,
        isWishlisted: false,
      ),
    ];

    notifyListeners();
  }

  void onProfileTap() {
    // Handle profile tap
  }

  void onShoppingBagTap() {
    // Handle shopping bag tap
  }

  void onSearchChanged(String query) {
    // Handle search query change
  }

  void onSeeAllTap(String section) {
    // Handle see all tap for different sections
  }

  void onCategoryTap(CategoryItemModel category) {
    // Handle category selection
  }

  void onProductTap(ProductItemModel product) {
    // Handle product tap
  }

  void onWishlistTap(ProductItemModel product) {
    List<ProductItemModel> updatedTopSelling =
        List.from(homeModel.topSellingProducts);
    List<ProductItemModel> updatedNewIn = List.from(homeModel.newInProducts);

    // Update top selling products
    for (int i = 0; i < updatedTopSelling.length; i++) {
      if (updatedTopSelling[i].productId == product.productId) {
        updatedTopSelling[i] = updatedTopSelling[i].copyWith(
          isWishlisted: !(updatedTopSelling[i].isWishlisted ?? false),
        );
        break;
      }
    }

    // Update new in products
    for (int i = 0; i < updatedNewIn.length; i++) {
      if (updatedNewIn[i].productId == product.productId) {
        updatedNewIn[i] = updatedNewIn[i].copyWith(
          isWishlisted: !(updatedNewIn[i].isWishlisted ?? false),
        );
        break;
      }
    }

    homeModel.topSellingProducts = updatedTopSelling;
    homeModel.newInProducts = updatedNewIn;
    notifyListeners();
  }
}
