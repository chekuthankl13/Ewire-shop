import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/cart_item_entity.dart';
import '../repository/cart_repository.dart';

class RemoveFromCart {
  final CartRepository repository;

  RemoveFromCart({required this.repository});

  Future<Either<Failure, List<CartItemEntity>>> call(int productId) {
    return repository.removeFromCart(productId);
  }
}
