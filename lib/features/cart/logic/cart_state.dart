import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/entity/cart_item_entity.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const factory CartState({
    @Default([]) List<CartItemEntity> items,
    @Default(false) bool isLoading,
    String? error,
  }) = _CartState;
}

extension CartStateX on CartState {
  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalItems =>
      items.fold(0, (sum, item) => sum + item.quantity);

  bool containsProduct(int productId) =>
      items.any((item) => item.productId == productId);
}
