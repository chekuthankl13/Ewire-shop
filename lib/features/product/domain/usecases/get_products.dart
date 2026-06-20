import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entity/product_entity.dart';
import '../repository/product_repository.dart';

class GetProducts extends Usecase<List<ProductEntity>, NoParams> {
  final ProductRepository repository;

  GetProducts({required this.repository});

  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParams param) {
    return repository.getProducts();
  }
}
