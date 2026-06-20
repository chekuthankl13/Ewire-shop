import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entity/cart_item_entity.dart';
import '../../domain/repository/cart_repository.dart';
import '../datasource/cart_local_datasource.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDatasource localDatasource;

  CartRepositoryImpl({required this.localDatasource});

  @override
  Either<Failure, List<CartItemEntity>> getCartItems() {
    try {
      final models = localDatasource.getCartItems();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItemEntity>>> addToCart(
      CartItemEntity item) async {
    try {
      final models = localDatasource.getCartItems();
      final index = models.indexWhere((m) => m.productId == item.productId);

      if (index >= 0) {
        models[index] = CartItemModel(
          productId: models[index].productId,
          title: models[index].title,
          price: models[index].price,
          image: models[index].image,
          quantity: models[index].quantity + 1,
        );
      } else {
        models.add(CartItemModel.fromEntity(item));
      }

      await localDatasource.saveCartItems(models);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItemEntity>>> removeFromCart(
      int productId) async {
    try {
      final models = localDatasource.getCartItems();
      models.removeWhere((m) => m.productId == productId);
      await localDatasource.saveCartItems(models);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItemEntity>>> updateQuantity(
      int productId, int quantity) async {
    try {
      final models = localDatasource.getCartItems();
      final index = models.indexWhere((m) => m.productId == productId);

      if (index >= 0) {
        if (quantity <= 0) {
          models.removeAt(index);
        } else {
          models[index] = CartItemModel(
            productId: models[index].productId,
            title: models[index].title,
            price: models[index].price,
            image: models[index].image,
            quantity: quantity,
          );
        }
      }

      await localDatasource.saveCartItems(models);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDatasource.clearCart();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(error: e.toString()));
    }
  }
}
