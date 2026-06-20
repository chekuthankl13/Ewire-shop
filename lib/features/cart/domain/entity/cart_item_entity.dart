class CartItemEntity {
  final int productId;
  final String title;
  final double price;
  final String image;
  final int quantity;

  const CartItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      productId: productId,
      title: title,
      price: price,
      image: image,
      quantity: quantity ?? this.quantity,
    );
  }
}
