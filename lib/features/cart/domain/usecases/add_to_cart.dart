import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/cart_item_entity.dart';
import '../repository/cart_repository.dart';

class AddToCart {
  final CartRepository repository;

  AddToCart({required this.repository});

  Future<Either<Failure, List<CartItemEntity>>> call(CartItemEntity item) {
    return repository.addToCart(item);
  }
}
