import 'package:flutter_bloc/flutter_bloc.dart';
import '../../product/domain/entity/product_entity.dart';
import '../domain/entity/cart_item_entity.dart';
import '../domain/usecases/add_to_cart.dart';
import '../domain/usecases/clear_cart.dart';
import '../domain/usecases/get_cart_items.dart';
import '../domain/usecases/remove_from_cart.dart';
import '../domain/usecases/update_cart_quantity.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartItems _getCartItems;
  final AddToCart _addToCart;
  final RemoveFromCart _removeFromCart;
  final UpdateCartQuantity _updateCartQuantity;
  final ClearCart _clearCart;

  CartCubit({
    required this._getCartItems,
    required this._addToCart,
    required this._removeFromCart,
    required this._updateCartQuantity,
    required this._clearCart,
  })  : super(const CartState());

  void loadCart() {
    final result = _getCartItems();
    result.fold(
      (failure) => emit(state.copyWith(error: failure.error)),
      (items) => emit(state.copyWith(items: items)),
    );
  }

  Future<void> addItem(ProductEntity product) async {
    final cartItem = CartItemEntity(
      productId: product.id,
      title: product.title,
      price: product.price,
      image: product.image,
      quantity: 1,
    );
    final result = await _addToCart(cartItem);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.error)),
      (items) => emit(state.copyWith(items: items, error: null)),
    );
  }

  Future<void> removeItem(int productId) async {
    final result = await _removeFromCart(productId);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.error)),
      (items) => emit(state.copyWith(items: items, error: null)),
    );
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    final result = await _updateCartQuantity(productId, quantity);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.error)),
      (items) => emit(state.copyWith(items: items, error: null)),
    );
  }

  Future<void> clearAllItems() async {
    final result = await _clearCart();
    result.fold(
      (failure) => emit(state.copyWith(error: failure.error)),
      (_) => emit(const CartState()),
    );
  }
}
