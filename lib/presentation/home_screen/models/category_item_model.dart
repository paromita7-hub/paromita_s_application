class CategoryItemModel {
  String? image;
  String? title;
  String? categoryId;

  CategoryItemModel({
    this.image,
    this.title,
    this.categoryId,
  });

  CategoryItemModel copyWith({
    String? image,
    String? title,
    String? categoryId,
  }) {
    return CategoryItemModel(
      image: image ?? this.image,
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
    );
  }
}
