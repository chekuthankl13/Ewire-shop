import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entity/product_entity.dart';
import '../../domain/repository/product_repository.dart';
import '../datasource/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource remoteDatasource;

  ProductRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    try {
      final models = await remoteDatasource.getProducts();
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on Exception catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductById(int id) async {
    try {
      final model = await remoteDatasource.getProductById(id);
      return Right(model.toEntity());
    } on Exception catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }
}
