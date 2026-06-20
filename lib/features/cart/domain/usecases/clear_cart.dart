import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../repository/cart_repository.dart';

class ClearCart {
  final CartRepository repository;

  ClearCart({required this.repository});

  Future<Either<Failure, void>> call() {
    return repository.clearCart();
  }
}
