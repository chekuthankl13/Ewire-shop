import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/cart_item_entity.dart';
import '../repository/cart_repository.dart';

class GetCartItems {
  final CartRepository repository;

  GetCartItems({required this.repository});

  Either<Failure, List<CartItemEntity>> call() {
    return repository.getCartItems();
  }
}
