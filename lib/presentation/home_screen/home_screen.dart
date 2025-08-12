import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import './provider/home_provider.dart';
import './widgets/category_item_widget.dart';
import './widgets/product_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<HomeProvider>(
      create: (context) => HomeProvider()..initialize(),
      child: const HomeScreen(),
    );
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      body: SafeArea(
        child: Consumer<HomeProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderSection(provider),
                  _buildSearchSection(provider),
                  _buildCategoriesSection(provider),
                  _buildTopSellingSection(provider),
                  _buildNewInSection(provider),
                  SizedBox(height: 80.h),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeaderSection(HomeProvider provider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => provider.onProfileTap(),
            child: CustomImageView(
              imagePath: ImageConstant.imgEllipse13,
              height: 40.h,
              width: 40.h,
              fit: BoxFit.cover,
              radius: BorderRadius.circular(20.h),
            ),
          ),
          Container(
            height: 40.h,
            width: 72.h,
            decoration: BoxDecoration(
              color: appTheme.colorFFF4F4,
              borderRadius: BorderRadius.circular(20.h),
            ),
            child: Center(
              child: Text(
                'Men',
                style: TextStyleHelper.instance.body12Bold,
              ),
            ),
          ),
          CustomButton(
            variant: CustomButtonVariant.icon,
            iconPath: ImageConstant.imgIconsaxBrokenBag2,
            backgroundColor: appTheme.colorFF8E6C,
            width: 40.h,
            height: 40.h,
            borderRadius: 20.h,
            onPressed: () => provider.onShoppingBagTap(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(HomeProvider provider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: appTheme.colorFFF4F4,
          borderRadius: BorderRadius.circular(20.h),
        ),
        child: TextFormField(
          controller: provider.searchController,
          onChanged: (value) => provider.onSearchChanged(value),
          decoration: InputDecoration(
            hintText: 'Search',
            hintStyle: TextStyleHelper.instance.body12Medium,
            prefixIcon: Padding(
              padding: EdgeInsets.all(12.h),
              child: CustomImageView(
                imagePath: ImageConstant.img,
                height: 16.h,
                width: 16.h,
              ),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 12.h),
          ),
          style: TextStyleHelper.instance.body12Medium,
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(HomeProvider provider) {
    return Padding(
      padding: EdgeInsets.all(24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories',
                style: TextStyleHelper.instance.title16Bold,
              ),
              CustomButton(
                variant: CustomButtonVariant.text,
                text: 'See All',
                textColor: appTheme.colorFF2727,
                fontSize: 16.fSize,
                fontWeight: FontWeight.w500,
                onPressed: () => provider.onSeeAllTap('categories'),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: provider.homeModel.categoryItems
                  .map((categoryItem) => CategoryItemWidget(
                        categoryItem: categoryItem,
                        onTap: () => provider.onCategoryTap(categoryItem),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopSellingSection(HomeProvider provider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Selling',
                style: TextStyleHelper.instance.title16Bold,
              ),
              CustomButton(
                variant: CustomButtonVariant.text,
                text: 'See All',
                textColor: appTheme.colorFF2727,
                fontSize: 16.fSize,
                fontWeight: FontWeight.w500,
                onPressed: () => provider.onSeeAllTap('top-selling'),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: provider.homeModel.topSellingProducts
                  .map((product) => ProductCardWidget(
                        product: product,
                        onTap: () => provider.onProductTap(product),
                        onWishlistTap: () => provider.onWishlistTap(product),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewInSection(HomeProvider provider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New In',
                style: TextStyleHelper.instance.title16Bold
                    .copyWith(color: appTheme.colorFF8E6C),
              ),
              CustomButton(
                variant: CustomButtonVariant.text,
                text: 'See All',
                textColor: appTheme.colorFF2727,
                fontSize: 16.fSize,
                fontWeight: FontWeight.w500,
                onPressed: () => provider.onSeeAllTap('new-in'),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: provider.homeModel.newInProducts
                  .map((product) => ProductCardWidget(
                        product: product,
                        onTap: () => provider.onProductTap(product),
                        onWishlistTap: () => provider.onWishlistTap(product),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 80.h,
      color: appTheme.whiteCustom,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: () {},
            child: CustomImageView(
              imagePath: ImageConstant.imgFrame50,
              height: 40.h,
              width: 40.h,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: CustomImageView(
              imagePath: ImageConstant.imgFrame54,
              height: 40.h,
              width: 40.h,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: CustomImageView(
              imagePath: ImageConstant.imgFrame52,
              height: 40.h,
              width: 40.h,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: CustomImageView(
              imagePath: ImageConstant.imgFrame53,
              height: 40.h,
              width: 40.h,
            ),
          ),
        ],
      ),
    );
  }
}
