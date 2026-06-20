import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/cart_item_entity.dart';
import '../repository/cart_repository.dart';

class UpdateCartQuantity {
  final CartRepository repository;

  UpdateCartQuantity({required this.repository});

  Future<Either<Failure, List<CartItemEntity>>> call(
      int productId, int quantity) {
    return repository.updateQuantity(productId, quantity);
  }
}
