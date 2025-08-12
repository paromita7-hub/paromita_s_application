class ProductItemModel {
  String? image;
  String? title;
  String? price;
  String? originalPrice;
  String? productId;
  String? wishlistIcon;
  bool? isWishlisted;

  ProductItemModel({
    this.image,
    this.title,
    this.price,
    this.originalPrice,
    this.productId,
    this.wishlistIcon,
    this.isWishlisted,
  });

  ProductItemModel copyWith({
    String? image,
    String? title,
    String? price,
    String? originalPrice,
    String? productId,
    String? wishlistIcon,
    bool? isWishlisted,
  }) {
    return ProductItemModel(
      image: image ?? this.image,
      title: title ?? this.title,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      productId: productId ?? this.productId,
      wishlistIcon: wishlistIcon ?? this.wishlistIcon,
      isWishlisted: isWishlisted ?? this.isWishlisted,
    );
  }
}
