import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/cart_item_entity.dart';

abstract class CartRepository {
  Either<Failure, List<CartItemEntity>> getCartItems();
  Future<Either<Failure, List<CartItemEntity>>> addToCart(CartItemEntity item);
  Future<Either<Failure, List<CartItemEntity>>> removeFromCart(int productId);
  Future<Either<Failure, List<CartItemEntity>>> updateQuantity(
      int productId, int quantity);
  Future<Either<Failure, void>> clearCart();
}
