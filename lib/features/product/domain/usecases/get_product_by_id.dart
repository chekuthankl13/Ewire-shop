import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entity/product_entity.dart';
import '../repository/product_repository.dart';

class GetProductById extends Usecase<ProductEntity, int> {
  final ProductRepository repository;

  GetProductById({required this.repository});

  @override
  Future<Either<Failure, ProductEntity>> call(int param) {
    return repository.getProductById(param);
  }
}
