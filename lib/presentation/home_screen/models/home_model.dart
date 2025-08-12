import './category_item_model.dart';
import './product_item_model.dart';

class HomeModel {
  List<CategoryItemModel> categoryItems;
  List<ProductItemModel> topSellingProducts;
  List<ProductItemModel> newInProducts;

  HomeModel({
    this.categoryItems =
        const [], // Modified: Added default empty list for null safety
    this.topSellingProducts =
        const [], // Modified: Added default empty list for null safety
    this.newInProducts =
        const [], // Modified: Added default empty list for null safety
  }) {
    categoryItems = categoryItems ?? [];
    topSellingProducts = topSellingProducts ?? [];
    newInProducts = newInProducts ?? [];
  }
}
