import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entity/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, ProductEntity>> getProductById(int id);
}
